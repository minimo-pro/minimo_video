import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/video_compressor_adapter.dart';
import '../data/video_file_adapter.dart';
import '../domain/compression_result.dart';
import '../domain/compression_settings.dart';
import '../domain/picked_video.dart';
import '../../../services/app_settings_service.dart';
import '../../../services/app_cache_service.dart';
import '../../../services/app_stats_service.dart';
import '../../../services/screen_awake_service.dart';
import '../../../services/background_compression_service.dart';
import 'compress_event.dart';
import 'compress_state.dart';

typedef RecordCompressions =
    Future<void> Function({required int videoCount, required int savedBytes});

class CompressBloc extends Bloc<CompressEvent, CompressState> {
  final VideoFileAdapter _videoFileAdapter;
  final VideoCompressorAdapter _videoCompressorAdapter;
  final AppSettingsService _appSettings;
  final ScreenAwakeService _screenAwakeService;
  final BackgroundCompressionService _backgroundCompression;
  final RecordCompressions _recordCompressions;
  Future<void>? _finalization;
  Future<bool>? _backgroundStart;
  bool _backgroundActive = false;
  bool _closing = false;
  final _fileOperations = <Future<void>>{};
  final _sessionFiles = <String>{};
  bool _cancelRequested = false;
  bool _resumeAfterBackground = false;
  bool _isBackgrounded = false;
  Future<void>? _backgroundCancellation;
  bool _screenAwakeEnabled = false;
  int _compressionRunId = 0;
  int _estimateRunId = 0;
  bool _estimatePending = true;
  Timer? _estimateDebounce;
  final _savedOutputPaths = <String>{};
  final _replacementSourceIdentifiers = <String>{};
  final _deletedSourceIdentifiers = <String>{};

  CompressBloc({
    List<PickedVideo> initialVideos = const [],
    CompressionSettings initialSettings = const CompressionSettings(),
    VideoFileAdapter? videoFileAdapter,
    VideoCompressorAdapter? videoCompressorAdapter,
    AppSettingsService? appSettings,
    ScreenAwakeService? screenAwakeService,
    BackgroundCompressionService? backgroundCompressionService,
    this._recordCompressions = AppStatsService.recordCompressions,
  }) : _videoFileAdapter = videoFileAdapter ?? VideoFileAdapter(),
       _videoCompressorAdapter =
           videoCompressorAdapter ?? VideoCompressorAdapter(),
       _appSettings = appSettings ?? AppSettingsService.instance,
       _screenAwakeService = screenAwakeService ?? ScreenAwakeService.instance,
       _backgroundCompression =
           backgroundCompressionService ?? BackgroundCompressionService(),
       super(CompressState.initial(initialVideos, settings: initialSettings)) {
    on<CompressThumbnailsRequested>(_handle(_onThumbnailsRequested));
    on<CompressEstimateRequested>(_handle(_onEstimateRequested));
    on<CompressVideosAdded>(_handle(_onVideosAdded));
    on<CompressSimpleQualityChanged>(_handle(_onSimpleQualityChanged));
    on<CompressResolutionChanged>(_handle(_onResolutionChanged));
    on<CompressSettingsChanged>(_handle(_onSettingsChanged));
    on<CompressStarted>(_handle(_onStarted));
    on<CompressProgressChanged>(_handle(_onProgressChanged));
    on<CompressCancelled>(_handle(_onCancelled));
    on<CompressBackgrounded>(_handle(_onBackgrounded));
    on<CompressForegroundResumed>(_handle(_onForegroundResumed));
    on<CompressResultsSaved>(_handle(_onResultsSaved));
    on<CompressMessagesCleared>(_handle(_onMessagesCleared));
    _sessionFiles.addAll(initialVideos.map((video) => video.path));
    add(const CompressThumbnailsRequested());
    add(const CompressEstimateRequested());
  }

  @override
  void add(CompressEvent event) {
    if (event is CompressVideosAdded) {
      _sessionFiles.addAll(event.videos.map((video) => video.path));
    }
    super.add(event);
  }

  EventHandler<E, CompressState> _handle<E extends CompressEvent>(
    EventHandler<E, CompressState> handler,
  ) => (event, emit) async {
    if (_closing) return;
    await useFiles(() async => handler(event, emit));
  };

  Future<T> useFiles<T>(Future<T> Function() operation) async {
    if (_closing) throw StateError('Compression session is closing');
    final done = Completer<void>();
    _fileOperations.add(done.future);
    try {
      return await operation();
    } finally {
      done.complete();
      _fileOperations.remove(done.future);
    }
  }

  void _requestEstimate() {
    _estimatePending = true;
    _estimateRunId++;
    _estimateDebounce?.cancel();
    _estimateDebounce = Timer(
      const Duration(milliseconds: 100),
      () => add(const CompressEstimateRequested()),
    );
  }

  Future<void> _onEstimateRequested(
    CompressEstimateRequested event,
    Emitter<CompressState> emit,
  ) async {
    if (state.status != CompressStatus.ready) return;
    final runId = ++_estimateRunId;
    final settings = state.settings;
    if (settings.targetBytes == null) {
      emit(state.copyWith(isEstimating: true));
    }
    final estimate = await _videoCompressorAdapter.estimateCompressedSize(
      state.videos.map((video) => video.path),
      settings,
      isCancelled: () => runId != _estimateRunId,
    );
    if (_closing || runId != _estimateRunId) return;
    _estimatePending = false;
    emit(
      state.copyWith(
        estimatedSize: state.settings.targetBytes == null
            ? estimate.bytes
            : state.targetTotal,
        hdrVideoPaths: {...state.hdrVideoPaths, ...estimate.hdrPaths},
        clearEstimatedSize: true,
        isEstimating: false,
      ),
    );
  }

  Future<void> _onThumbnailsRequested(
    CompressThumbnailsRequested event,
    Emitter<CompressState> emit,
  ) async {
    final count = state.videos.length < 3 ? state.videos.length : 3;

    for (var i = 0; i < count; i++) {
      if (state.status != CompressStatus.ready) return;
      if (i < state.thumbnailPaths.length && state.thumbnailPaths[i] != null) {
        continue;
      }
      final path = await _videoCompressorAdapter.createThumbnail(
        state.videos[i].path,
      );
      if (path != null && path.isNotEmpty) _sessionFiles.add(path);
      if (_closing ||
          state.status != CompressStatus.ready ||
          i >= state.thumbnailPaths.length) {
        return;
      }
      final thumbnails = List<String?>.of(state.thumbnailPaths);
      thumbnails[i] = path ?? '';
      emit(state.copyWith(thumbnailPaths: thumbnails));
    }
  }

  void _onVideosAdded(CompressVideosAdded event, Emitter<CompressState> emit) {
    if (state.status != CompressStatus.ready || event.videos.isEmpty) return;

    final identities = state.videos.map(_videoIdentity).toSet();
    final addedVideos = <PickedVideo>[];
    for (final video in event.videos) {
      if (identities.add(_videoIdentity(video))) {
        addedVideos.add(video);
      }
    }
    if (addedVideos.isEmpty) return;

    emit(
      state.copyWith(
        videos: [...state.videos, ...addedVideos],
        thumbnailPaths: [
          ...state.thumbnailPaths,
          ...List<String?>.filled(addedVideos.length, null),
        ],
        videoStatuses: [
          ...state.videoStatuses,
          ...List<VideoCompressionStatus>.filled(
            addedVideos.length,
            VideoCompressionStatus.waiting,
          ),
        ],
        clearEstimatedSize: true,
        isEstimating: true,
      ),
    );
    add(const CompressThumbnailsRequested());
    _requestEstimate();
  }

  String _videoIdentity(PickedVideo video) {
    final sourceIdentifier = video.sourceIdentifier;
    if (sourceIdentifier != null && sourceIdentifier.isNotEmpty) {
      return 'source:$sourceIdentifier';
    }
    return 'file:${video.name}\u0000${video.size}';
  }

  void _onSimpleQualityChanged(
    CompressSimpleQualityChanged event,
    Emitter<CompressState> emit,
  ) {
    switch (event.quality) {
      case SimpleCompressionQuality.high:
        emit(
          state.copyWith(
            settings: const CompressionSettings(crf: 22, resolution: null),
            isEstimating: true,
          ),
        );
      case SimpleCompressionQuality.medium:
        emit(
          state.copyWith(
            settings: const CompressionSettings(
              crf: 28,
              resolution: '1280:720',
            ),
            isEstimating: true,
          ),
        );
      case SimpleCompressionQuality.low:
        emit(
          state.copyWith(
            settings: const CompressionSettings(crf: 34, resolution: '854:480'),
            isEstimating: true,
          ),
        );
    }
    _requestEstimate();
  }

  void _onResolutionChanged(
    CompressResolutionChanged event,
    Emitter<CompressState> emit,
  ) {
    emit(
      state.copyWith(
        settings: state.settings.copyWith(resolution: event.resolution),
        isEstimating: true,
      ),
    );
    _requestEstimate();
  }

  void _onSettingsChanged(
    CompressSettingsChanged event,
    Emitter<CompressState> emit,
  ) {
    if (event.settings.targetBytes != null) {
      // Keep pending metadata discovery alive for HDR warnings.
      final next = state.copyWith(
        settings: event.settings,
        isEstimating: false,
      );
      emit(
        next.copyWith(
          estimatedSize: next.targetTotal,
          clearEstimatedSize: true,
        ),
      );
      return;
    }
    emit(state.copyWith(settings: event.settings, isEstimating: true));
    _requestEstimate();
  }

  @override
  Future<void> close() async {
    _closing = true;
    _cancelRequested = true;
    _compressionRunId++;
    _estimateDebounce?.cancel();
    _estimateRunId++;
    if (state.status == CompressStatus.processing) {
      await _videoCompressorAdapter.cancelCompression();
    }
    await (_finalization ?? _finishBackground(success: false));
    await Future.wait(_fileOperations.toList());
    await _setScreenAwake(false);
    await super.close();
    await AppCacheService.removeFiles(_sessionFiles);
  }

  Future<void> _onStarted(
    CompressStarted event,
    Emitter<CompressState> emit,
  ) async {
    // The previous run still owns the background token until its write finishes.
    if (_finalization != null) await _finalization;
    if (_closing || state.status == CompressStatus.processing) return;
    if (state.settings.targetBytes != null && state.targetTotal == null) {
      return;
    }
    _savedOutputPaths.clear();
    _replacementSourceIdentifiers.clear();
    _deletedSourceIdentifiers.clear();
    return _runCompression(emit);
  }

  Future<void> _runCompression(
    Emitter<CompressState> emit, {
    int startIndex = 0,
  }) async {
    if (state.videos.isEmpty || _closing) return;

    _estimateDebounce?.cancel();
    _estimateRunId++;
    _cancelRequested = false;
    _resumeAfterBackground = false;
    _backgroundActive = false;
    final runId = ++_compressionRunId;
    final previousElapsed = startIndex == 0 ? Duration.zero : state.elapsed;
    final stopwatch = Stopwatch()..start();
    Duration elapsed() => previousElapsed + stopwatch.elapsed;
    final videos = List<PickedVideo>.of(state.videos);
    final totalWeight = videos.fold<int>(
      0,
      (sum, video) => sum + (video.size > 0 ? video.size : 1),
    );
    var completedWeight = videos
        .take(startIndex)
        .fold<int>(0, (sum, video) => sum + (video.size > 0 ? video.size : 1));
    var videoStatuses =
        startIndex == 0
              ? List<VideoCompressionStatus>.filled(
                  videos.length,
                  VideoCompressionStatus.waiting,
                )
              : List<VideoCompressionStatus>.of(state.videoStatuses)
          ..[startIndex] = VideoCompressionStatus.waiting;
    final previousResults = state.results.take(startIndex).toList();
    emit(
      state.copyWith(
        status: CompressStatus.processing,
        canCompressInBackground: false,
        results: previousResults,
        videoStatuses: videoStatuses,
        compressionRunId: runId,
        processingIndex: startIndex,
        progress: completedWeight / totalWeight,
        currentVideoProgress: 0,
        elapsed: previousElapsed,
        isSaved: false,
        isEstimating: false,
        clearSaveNotification: true,
        clearCompressionError: startIndex == 0,
      ),
    );

    _backgroundStart = _backgroundCompression.start(
      onCancel: () {
        if (!_closing && !isClosed && runId == _compressionRunId) {
          add(const CompressCancelled());
        }
      },
    );
    await _setScreenAwake(_appSettings.preventScreenSleep);
    try {
      final backgroundActive = await _backgroundStart!;
      if (_cancelRequested || runId != _compressionRunId) return;
      _backgroundActive = backgroundActive;
      emit(state.copyWith(canCompressInBackground: backgroundActive));
      for (var i = startIndex; i < videos.length; i++) {
        if (_cancelRequested || runId != _compressionRunId) return;
        emit(
          state.copyWith(
            processingIndex: i,
            progress: completedWeight / totalWeight,
            currentVideoProgress: 0,
            elapsed: elapsed(),
            videoStatuses: videoStatuses = _videoStatusesWith(
              videoStatuses,
              i,
              VideoCompressionStatus.processing,
            ),
          ),
        );

        unawaited(
          _backgroundCompression.update(state.progress, i + 1, videos.length),
        );
        final video = videos[i];
        final weightBeforeVideo = completedWeight;
        late final CompressionResult result;
        var videoStatus = VideoCompressionStatus.compressed;
        try {
          result = await _videoCompressorAdapter.compress(
            video.path,
            video.name,
            state.settings,
            addKompressoPrefix: _appSettings.addKompressoPrefix,
            onProgress: (videoProgress) {
              if (_cancelRequested || runId != _compressionRunId) return;
              final videoWeight = video.size > 0 ? video.size : 1;
              final overallProgress =
                  (weightBeforeVideo + videoWeight * videoProgress) /
                  totalWeight;
              add(
                CompressProgressChanged(
                  runId: runId,
                  progress: overallProgress.clamp(0, 1).toDouble(),
                  currentVideoProgress: videoProgress.clamp(0, 1).toDouble(),
                  elapsed: elapsed(),
                ),
              );
            },
          );
        } catch (error) {
          if (_cancelRequested || runId != _compressionRunId) return;
          if (kDebugMode) {
            debugPrint('Video compression failed (${i + 1}): $error');
          }
          result = CompressionResult(
            success: false,
            failure: VideoCompressorAdapter.failureFor(error),
          );
          videoStatus = VideoCompressionStatus.failed;
          emit(state.copyWith(compressionError: error));
        }

        if (result.outputPath case final outputPath?) {
          _sessionFiles.add(outputPath);
          if (_cancelRequested || runId != _compressionRunId) {
            await AppCacheService.removeFiles([outputPath]);
            _sessionFiles.remove(outputPath);
          }
        }
        if (_cancelRequested || runId != _compressionRunId) return;
        if (videoStatus == VideoCompressionStatus.compressed &&
            !result.success) {
          videoStatus = VideoCompressionStatus.skipped;
        }
        completedWeight += video.size > 0 ? video.size : 1;

        emit(
          state.copyWith(
            hdrVideoPaths: result.sourceIsHdr
                ? {...state.hdrVideoPaths, video.path}
                : null,
            results: [
              ...state.results,
              CompressedVideo(source: video, result: result),
            ],
            videoStatuses: videoStatuses = _videoStatusesWith(
              videoStatuses,
              i,
              videoStatus,
            ),
            progress: (completedWeight / totalWeight).clamp(0, 1).toDouble(),
            elapsed: elapsed(),
          ),
        );
      }

      await _setScreenAwake(false);
      if (_cancelRequested || runId != _compressionRunId) return;
      final videoCount = state.successResults.length;
      final savedBytes = state.resultsOriginalSize - state.compressedSize;
      emit(
        state.copyWith(
          status: CompressStatus.done,
          progress: 1,
          elapsed: elapsed(),
        ),
      );
      _finalization = _finalizeBatch(
        videoCount: videoCount,
        savedBytes: savedBytes,
        success: !videoStatuses.contains(VideoCompressionStatus.failed),
      );
      await _finalization;
    } finally {
      if (runId == _compressionRunId) _finalization = null;
      if (runId == _compressionRunId && state.status != CompressStatus.done) {
        await _setScreenAwake(false);
        await _finishBackground(success: false);
      }
      stopwatch.stop();
    }
  }

  Future<void> _finalizeBatch({
    required int videoCount,
    required int savedBytes,
    required bool success,
  }) async {
    try {
      if (videoCount > 0) {
        await _recordCompressions(
          videoCount: videoCount,
          savedBytes: savedBytes,
        ).onError((_, _) {});
      }
    } finally {
      await _finishBackground(success: success);
    }
  }

  Future<void> _finishBackground({required bool success}) async {
    final start = _backgroundStart;
    if (start == null) return;
    await start;
    await _backgroundCompression.finish(success: success);
    if (identical(start, _backgroundStart)) _backgroundStart = null;
  }

  Future<void> _onForegroundResumed(
    CompressForegroundResumed event,
    Emitter<CompressState> emit,
  ) async {
    _isBackgrounded = false;
    if (state.status != CompressStatus.processing) return;
    await _backgroundStart;
    if (_isBackgrounded ||
        _backgroundActive ||
        !_resumeAfterBackground ||
        _closing ||
        state.status != CompressStatus.processing) {
      return;
    }
    final runId = _compressionRunId;
    final startIndex = state.processingIndex;
    await _backgroundCancellation;
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (_closing ||
        isClosed ||
        _isBackgrounded ||
        !_resumeAfterBackground ||
        runId != _compressionRunId ||
        state.status != CompressStatus.processing) {
      return;
    }
    await _runCompression(emit, startIndex: startIndex);
  }

  Future<void> _onBackgrounded(
    CompressBackgrounded event,
    Emitter<CompressState> emit,
  ) async {
    _isBackgrounded = true;
    await _backgroundStart;
    if (_backgroundActive ||
        _closing ||
        state.status != CompressStatus.processing ||
        _resumeAfterBackground) {
      return;
    }
    _resumeAfterBackground = true;
    _cancelRequested = true;
    _compressionRunId++;
    _backgroundCancellation = _cancelForBackground();
    await _backgroundCancellation;
  }

  Future<void> _cancelForBackground() async {
    await _videoCompressorAdapter.cancelCompression();
    await _finishBackground(success: false);
    await _setScreenAwake(false);
  }

  void _onProgressChanged(
    CompressProgressChanged event,
    Emitter<CompressState> emit,
  ) {
    if (event.runId != _compressionRunId) return;
    if (state.status != CompressStatus.processing || _cancelRequested) return;
    if (event.progress < state.progress) return;
    if (_backgroundActive) {
      unawaited(
        _backgroundCompression.update(
          event.progress,
          state.processingIndex + 1,
          state.videos.length,
        ),
      );
    }
    emit(
      state.copyWith(
        progress: event.progress,
        currentVideoProgress: event.currentVideoProgress,
        elapsed: event.elapsed,
      ),
    );
  }

  Future<void> _onCancelled(
    CompressCancelled event,
    Emitter<CompressState> emit,
  ) async {
    if (state.status != CompressStatus.processing) return;
    _cancelRequested = true;
    _compressionRunId++;
    await _videoCompressorAdapter.cancelCompression();
    await _finishBackground(success: false);
    final outputs = state.successfulOutputPaths;
    await AppCacheService.removeFiles(outputs);
    _sessionFiles.removeAll(outputs);
    await _setScreenAwake(false);
    emit(
      state.copyWith(
        status: CompressStatus.ready,
        canCompressInBackground: false,
        results: const [],
        videoStatuses: List<VideoCompressionStatus>.filled(
          state.videos.length,
          VideoCompressionStatus.waiting,
        ),
        processingIndex: 0,
        progress: 0,
        currentVideoProgress: 0,
        elapsed: Duration.zero,
        clearCompressionError: true,
      ),
    );
    // Starting compression invalidates any unfinished HDR discovery.
    if (!_closing && _estimatePending) _requestEstimate();
  }

  Future<void> _onResultsSaved(
    CompressResultsSaved event,
    Emitter<CompressState> emit,
  ) async {
    if (state.isSaving) return;
    final successfulResults = state.successResults
        .where((item) => item.result.outputPath != null)
        .toList();
    if (successfulResults.isEmpty) return;
    final allowAdditionalCopy =
        state.isSaved &&
        event.preserveMetadataSourceIdentifiers.isEmpty &&
        event.deleteSourceIdentifiers.isEmpty;

    emit(state.copyWith(isSaving: true, clearSaveNotification: true));

    try {
      final metadataIdentifiers = event.preserveMetadataSourceIdentifiers;
      final deleteIdentifiers = event.deleteSourceIdentifiers;
      final album = _appSettings.saveVideosToAlbum
          ? AppSettingsService.albumName
          : null;
      final metadataWarnings = <String>[];
      var savedAnyVideo = false;

      for (final item in successfulResults) {
        final outputPath = item.result.outputPath;
        if (outputPath == null) continue;
        final sourceIdentifier = item.source.sourceIdentifier;
        if (sourceIdentifier != null &&
            metadataIdentifiers.contains(sourceIdentifier)) {
          if (_replacementSourceIdentifiers.contains(sourceIdentifier)) {
            continue;
          }
          final save = await _videoFileAdapter.saveReplacement(
            outputPath,
            sourceIdentifier,
            album: album,
            captureDate: item.source.captureDate,
            latitude: item.source.latitude,
            longitude: item.source.longitude,
          );
          _replacementSourceIdentifiers.add(sourceIdentifier);
          _savedOutputPaths.add(outputPath);
          savedAnyVideo = true;
          metadataWarnings.addAll(save.warnings);
        } else {
          if (_savedOutputPaths.contains(outputPath) && !allowAdditionalCopy) {
            continue;
          }
          await _videoFileAdapter.saveToGallery(outputPath, album: album);
          _savedOutputPaths.add(outputPath);
          savedAnyVideo = true;
        }
      }

      if (deleteIdentifiers.isEmpty) {
        if (!savedAnyVideo) {
          emit(state.copyWith(isSaving: false, clearSaveNotification: true));
          return;
        }
        emit(
          state.copyWith(
            savedVideoCount: successfulResults.length,
            deletedOriginalCount: 0,
            metadataError: metadataWarnings.isEmpty
                ? null
                : metadataWarnings.join('; '),
            isSaving: false,
            isSaved: true,
            clearSaveNotification: true,
          ),
        );
        return;
      }

      var deletedOriginalCount = 0;
      try {
        final pendingIdentifiers = deleteIdentifiers.difference(
          _deletedSourceIdentifiers,
        );
        if (pendingIdentifiers.isEmpty) {
          emit(state.copyWith(isSaving: false, clearSaveNotification: true));
          return;
        }
        deletedOriginalCount = await _videoFileAdapter.deleteOriginals(
          pendingIdentifiers,
        );
        if (deletedOriginalCount == pendingIdentifiers.length) {
          _deletedSourceIdentifiers.addAll(pendingIdentifiers);
        }

        emit(
          state.copyWith(
            savedVideoCount: successfulResults.length,
            deletedOriginalCount: deletedOriginalCount,
            metadataError: metadataWarnings.isEmpty
                ? null
                : metadataWarnings.join('; '),
            isSaving: false,
            isSaved: true,
            clearSaveNotification: true,
          ),
        );
      } catch (error) {
        emit(
          state.copyWith(
            savedVideoCount: successfulResults.length,
            deletedOriginalCount: deletedOriginalCount,
            deleteError: error,
            metadataError: metadataWarnings.isEmpty
                ? null
                : metadataWarnings.join('; '),
            isSaving: false,
            isSaved: true,
            clearSaveNotification: true,
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          saveError: e,
          isSaving: false,
          clearSaveNotification: true,
        ),
      );
    }
  }

  void _onMessagesCleared(
    CompressMessagesCleared event,
    Emitter<CompressState> emit,
  ) {
    emit(state.copyWith(clearSaveNotification: true));
  }

  List<VideoCompressionStatus> _videoStatusesWith(
    List<VideoCompressionStatus> statuses,
    int index,
    VideoCompressionStatus status,
  ) {
    final next = List<VideoCompressionStatus>.of(statuses);
    if (index >= 0 && index < next.length) next[index] = status;
    return next;
  }

  Future<void> _setScreenAwake(bool enabled) async {
    if (enabled == _screenAwakeEnabled) return;
    _screenAwakeEnabled = enabled;
    try {
      await _screenAwakeService.setEnabled(enabled);
    } catch (_) {
      _screenAwakeEnabled = !enabled;
    }
  }
}
