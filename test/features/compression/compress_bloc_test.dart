import 'dart:async';

import 'package:flutter/services.dart';
import 'package:minimo_video/services/background_compression_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_video/features/compression/bloc/compress_bloc.dart';
import 'package:minimo_video/features/compression/bloc/compress_event.dart';
import 'package:minimo_video/features/compression/bloc/compress_state.dart';
import 'package:minimo_video/features/compression/data/video_file_adapter.dart';
import 'package:minimo_video/features/compression/data/video_compressor_adapter.dart';
import 'package:minimo_video/features/compression/domain/compression_result.dart';
import 'package:minimo_video/features/compression/domain/compression_settings.dart';
import 'package:minimo_video/features/compression/domain/picked_video.dart';
import 'package:minimo_video/services/app_settings_service.dart';
import 'package:minimo_video/services/app_stats_service.dart';
import 'package:minimo_video/services/screen_awake_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FailingCompressor extends VideoCompressorAdapter {
  String message = 'encoder failed';

  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<CompressionResult> compress(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    bool addKompressoPrefix = true,
    void Function(double progress)? onProgress,
  }) async {
    throw StateError(message);
  }
}

class _EstimatingCompressor extends VideoCompressorAdapter {
  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<({int? bytes, Set<String> hdrPaths})> estimateCompressedSize(
    Iterable<String> inputPaths,
    CompressionSettings settings, {
    bool Function()? isCancelled,
  }) async => (
    bytes: 15,
    hdrPaths: {
      for (final path in inputPaths)
        if (path.contains('hdr')) path,
    },
  );
}

class _ResultHdrCompressor extends VideoCompressorAdapter {
  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<({int? bytes, Set<String> hdrPaths})> estimateCompressedSize(
    Iterable<String> inputPaths,
    CompressionSettings settings, {
    bool Function()? isCancelled,
  }) async => (bytes: null, hdrPaths: const <String>{});

  @override
  Future<CompressionResult> compress(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    bool addKompressoPrefix = true,
    void Function(double progress)? onProgress,
  }) async =>
      CompressionResult(success: false, sourceIsHdr: inputPath.contains('hdr'));
}

class _QueuedEstimatingCompressor extends _ControlledCompressor {
  final firstStarted = Completer<void>();
  final releaseFirst = Completer<void>();
  final releaseUncancelled = Completer<void>();
  Future<void> _tail = Future.value();
  var calls = 0;

  @override
  Future<({int? bytes, Set<String> hdrPaths})> estimateCompressedSize(
    Iterable<String> inputPaths,
    CompressionSettings settings, {
    bool Function()? isCancelled,
  }) async {
    final previous = _tail;
    final done = Completer<void>();
    _tail = done.future;
    await previous;
    try {
      calls++;
      if (calls == 1) {
        firstStarted.complete();
        await releaseFirst.future;
        if (isCancelled?.call() != true) await releaseUncancelled.future;
      }
      return (
        bytes: settings.crf.round(),
        hdrPaths: inputPaths.where((path) => path.contains('hdr')).toSet(),
      );
    } finally {
      done.complete();
    }
  }

  void unblock() {
    if (!releaseUncancelled.isCompleted) releaseUncancelled.complete();
  }
}

class _MixedCompressor extends VideoCompressorAdapter {
  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<CompressionResult> compress(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    bool addKompressoPrefix = true,
    void Function(double progress)? onProgress,
  }) async {
    onProgress?.call(1);
    return inputPath.contains('ok')
        ? const CompressionResult(
            success: true,
            originalSize: 100,
            outputSize: 40,
            outputPath: '/ok-small.mp4',
          )
        : const CompressionResult(
            success: false,
            originalSize: 100,
            outputSize: 100,
          );
  }
}

class _ControlledCompressor extends VideoCompressorAdapter {
  final completer = Completer<CompressionResult>();
  var cancelCalls = 0;

  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<CompressionResult> compress(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    bool addKompressoPrefix = true,
    void Function(double progress)? onProgress,
  }) {
    return completer.future;
  }

  @override
  Future<void> cancelCompression() async => cancelCalls++;
}

class _DelayedBackgroundCancelCompressor extends VideoCompressorAdapter {
  final runs = <Completer<CompressionResult>>[];
  final firstStarted = Completer<void>();
  final secondStarted = Completer<void>();
  final cancellationStarted = Completer<void>();
  final releaseCancellation = Completer<void>();
  final cancellationFinished = Completer<void>();

  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<CompressionResult> compress(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    bool addKompressoPrefix = true,
    void Function(double progress)? onProgress,
  }) {
    final result = Completer<CompressionResult>();
    runs.add(result);
    if (runs.length == 1) firstStarted.complete();
    if (runs.length == 2) secondStarted.complete();
    return result.future;
  }

  @override
  Future<void> cancelCompression() async {
    if (runs.isEmpty || runs.last.isCompleted) return;
    final active = runs.last;
    if (!cancellationStarted.isCompleted) cancellationStarted.complete();
    await releaseCancellation.future;
    if (!active.isCompleted) {
      active.complete(const CompressionResult(success: false));
    }
    if (!cancellationFinished.isCompleted) cancellationFinished.complete();
  }

  void release() {
    if (!releaseCancellation.isCompleted) releaseCancellation.complete();
    for (final run in runs) {
      if (!run.isCompleted) {
        run.complete(const CompressionResult(success: false));
      }
    }
  }
}

class _WeightedProgressCompressor extends VideoCompressorAdapter {
  final firstStarted = Completer<void>();
  final firstResult = Completer<CompressionResult>();
  void Function(double progress)? firstProgress;
  var calls = 0;

  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<CompressionResult> compress(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    bool addKompressoPrefix = true,
    void Function(double progress)? onProgress,
  }) {
    calls++;
    if (calls == 1) {
      firstProgress = onProgress;
      firstStarted.complete();
      return firstResult.future;
    }
    return Future.value(const CompressionResult(success: false));
  }
}

class _StaleProgressCompressor extends VideoCompressorAdapter {
  void Function(double progress)? staleProgress;
  final secondRun = Completer<CompressionResult>();
  var calls = 0;

  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<CompressionResult> compress(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    bool addKompressoPrefix = true,
    void Function(double progress)? onProgress,
  }) {
    calls++;
    if (calls == 1) {
      staleProgress = onProgress;
      return Future.value(
        const CompressionResult(
          success: true,
          originalSize: 100,
          outputSize: 40,
          outputPath: '/small.mp4',
        ),
      );
    }
    return secondRun.future;
  }
}

class _IosRecoveryCompressor extends VideoCompressorAdapter {
  final interrupted = Completer<CompressionResult>();
  final calls = <String>[];
  var cancelCalls = 0;

  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<CompressionResult> compress(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    bool addKompressoPrefix = true,
    void Function(double progress)? onProgress,
  }) {
    calls.add(inputPath);
    if (calls.length == 2) return interrupted.future;
    return Future.value(
      CompressionResult(
        success: true,
        originalSize: 100,
        outputSize: 40,
        outputPath: '$inputPath-small.mp4',
      ),
    );
  }

  @override
  Future<void> cancelCompression() async {
    cancelCalls++;
    interrupted.complete(const CompressionResult(success: false));
  }
}

class _SavingFileAdapter extends VideoFileAdapter {
  List<String> deletedIdentifiers = const [];
  final calls = <String>[];
  String? captureDate;
  double? latitude;
  double? longitude;

  @override
  Future<void> saveToGallery(String filePath, {String? album}) async {
    calls.add('save:$filePath');
  }

  @override
  Future<GallerySaveResult> saveReplacement(
    String filePath,
    String sourceIdentifier, {
    String? album,
    String? captureDate,
    double? latitude,
    double? longitude,
  }) async {
    calls.add('replace:$sourceIdentifier');
    this.captureDate = captureDate;
    this.latitude = latitude;
    this.longitude = longitude;
    return const GallerySaveResult();
  }

  @override
  Future<int> deleteOriginals(Iterable<String> sourceIdentifiers) async {
    deletedIdentifiers = sourceIdentifiers.toList();
    calls.add('delete:${deletedIdentifiers.join(',')}');
    return deletedIdentifiers.length;
  }
}

class _FailingSaveFileAdapter extends _SavingFileAdapter {
  @override
  Future<GallerySaveResult> saveReplacement(
    String filePath,
    String sourceIdentifier, {
    String? album,
    String? captureDate,
    double? latitude,
    double? longitude,
  }) async {
    throw StateError('gallery unavailable');
  }
}

class _WarningSaveFileAdapter extends _SavingFileAdapter {
  @override
  Future<GallerySaveResult> saveReplacement(
    String filePath,
    String sourceIdentifier, {
    String? album,
    String? captureDate,
    double? latitude,
    double? longitude,
  }) async {
    calls.add('replace:$sourceIdentifier');
    return const GallerySaveResult(warnings: ['favorite_unavailable']);
  }
}

class _UnavailableAfterDeleteFileAdapter extends _SavingFileAdapter {
  @override
  Future<GallerySaveResult> saveReplacement(
    String filePath,
    String sourceIdentifier, {
    String? album,
    String? captureDate,
    double? latitude,
    double? longitude,
  }) async {
    if (calls.any((call) => call.startsWith('replace:'))) {
      throw PlatformException(
        code: 'save_failed',
        message: 'original Photos asset is unavailable',
      );
    }
    return super.saveReplacement(
      filePath,
      sourceIdentifier,
      album: album,
      captureDate: captureDate,
      latitude: latitude,
      longitude: longitude,
    );
  }
}

class _FakeScreenAwakeService extends ScreenAwakeService {
  final calls = <bool>[];
  final disabling = Completer<void>();
  Completer<void>? disableGate;

  @override
  Future<void> setEnabled(bool enabled) async {
    calls.add(enabled);
    if (!enabled) {
      if (!disabling.isCompleted) disabling.complete();
      await disableGate?.future;
    }
  }
}

class _BackgroundService extends BackgroundCompressionService {
  int starts = 0;
  final grant = Completer<bool>();
  VoidCallback? cancel;
  final updates = <double>[];
  final completions = <bool>[];
  final firstFinish = Completer<void>();

  @override
  Future<bool> start({required VoidCallback onCancel}) {
    starts++;
    cancel = onCancel;
    return grant.future;
  }

  @override
  Future<void> update(double progress, int index, int count) async {
    updates.add(progress);
  }

  @override
  Future<void> finish({required bool success}) async {
    completions.add(success);
    if (!firstFinish.isCompleted) firstFinish.complete();
  }
}

void main() {
  test(
    'granted background runtime keeps the batch running across lifecycle changes',
    () async {
      final background = _BackgroundService()..grant.complete(true);
      final compressor = _WeightedProgressCompressor();
      final bloc = CompressBloc(
        initialVideos: const [
          PickedVideo(path: '/one.mp4', name: 'one.mp4', size: 100),
          PickedVideo(path: '/two.mp4', name: 'two.mp4', size: 300),
        ],
        videoCompressorAdapter: compressor,
        backgroundCompressionService: background,
      );
      bloc.add(const CompressStarted());
      while (compressor.firstProgress == null) {
        await Future<void>.delayed(Duration.zero);
      }
      expect(bloc.state.canCompressInBackground, isTrue);
      bloc.add(const CompressBackgrounded());
      bloc.add(const CompressForegroundResumed());
      compressor.firstProgress!(0.5);
      await Future<void>.delayed(Duration.zero);
      expect(background.updates, contains(0.125));
      compressor.firstResult.complete(const CompressionResult(success: false));
      await bloc.stream.firstWhere(
        (state) => state.status == CompressStatus.done,
      );
      expect(compressor.calls, 2);
      await bloc.close();
      expect(background.completions, [true]);
    },
  );

  test(
    'system cancellation cancels the encoder and releases background runtime',
    () async {
      final background = _BackgroundService()..grant.complete(true);
      final compressor = _ControlledCompressor();
      final bloc = CompressBloc(
        initialVideos: const [
          PickedVideo(path: '/one.mp4', name: 'one.mp4', size: 100),
        ],
        videoCompressorAdapter: compressor,
        backgroundCompressionService: background,
      );
      bloc.add(const CompressStarted());
      await bloc.stream.firstWhere((state) => state.canCompressInBackground);
      background.cancel!();
      await bloc.stream.firstWhere(
        (state) => state.status == CompressStatus.ready,
      );
      expect(compressor.cancelCalls, 1);
      expect(background.completions, [false]);
      expect(bloc.state.canCompressInBackground, isFalse);
      compressor.completer.complete(const CompressionResult(success: false));
      await bloc.close();
    },
  );

  test('backgrounding during task admission waits for the grant', () async {
    final background = _BackgroundService();
    final compressor = _ControlledCompressor();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/one.mp4', name: 'one.mp4', size: 100),
      ],
      videoCompressorAdapter: compressor,
      backgroundCompressionService: background,
    );
    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.processing,
    );
    bloc.add(const CompressBackgrounded());
    await Future<void>.delayed(Duration.zero);
    background.grant.complete(true);
    await bloc.stream.firstWhere((state) => state.canCompressInBackground);
    expect(compressor.cancelCalls, 0);
    compressor.completer.complete(const CompressionResult(success: false));
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );
    await bloc.close();
  });

  test('uses shortcut settings for initial estimate and UI state', () {
    final bloc = CompressBloc(
      initialSettings: const CompressionSettings(crf: 22, resolution: null),
    );
    addTearDown(bloc.close);

    expect(bloc.state.settings.simpleQuality, SimpleCompressionQuality.high);
  });
  test('quality presets survive reload with the matching resolution', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = AppSettingsService.instance;
    await settings.load();
    addTearDown(() async {
      SharedPreferences.setMockInitialValues({});
      await settings.load();
    });
    expect(settings.compressionQuality, SimpleCompressionQuality.medium);
    final bloc = CompressBloc(videoCompressorAdapter: _EstimatingCompressor());

    for (final (quality, crf, resolution) in [
      (SimpleCompressionQuality.high, 22.0, null),
      (SimpleCompressionQuality.medium, 28.0, '1280:720'),
      (SimpleCompressionQuality.low, 34.0, '854:480'),
    ]) {
      bloc.add(CompressSimpleQualityChanged(quality));
      await bloc.stream.firstWhere(
        (state) =>
            state.settings.crf == crf &&
            state.settings.resolution == resolution,
      );
      await settings.load();
      final restored = CompressBloc();
      expect(restored.state.settings.crf, crf);
      expect(restored.state.settings.resolution, resolution);
      await restored.close();
    }

    await bloc.close();
  });

  test('adds picked videos while keeping compression settings', () async {
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/one.mp4', name: 'one.mp4', size: 100),
      ],
      videoCompressorAdapter: _EstimatingCompressor(),
    );

    bloc.add(
      const CompressSettingsChanged(
        CompressionSettings(
          crf: 34,
          resolution: '854:480',
          audioMode: CompressionAudioMode.remove,
        ),
      ),
    );
    await bloc.stream.firstWhere(
      (state) => state.settings.audioMode == CompressionAudioMode.remove,
    );

    bloc.add(
      const CompressVideosAdded([
        PickedVideo(path: '/two.mp4', name: 'two.mp4', size: 200),
        PickedVideo(path: '/three.mp4', name: 'three.mp4', size: 300),
      ]),
    );
    await bloc.stream.firstWhere((state) => state.videos.length == 3);

    expect(bloc.state.videos.map((video) => video.name), [
      'one.mp4',
      'two.mp4',
      'three.mp4',
    ]);
    expect(bloc.state.thumbnailPaths, hasLength(3));
    expect(bloc.state.videoStatuses, [
      VideoCompressionStatus.waiting,
      VideoCompressionStatus.waiting,
      VideoCompressionStatus.waiting,
    ]);
    expect(bloc.state.settings.resolution, '854:480');
    expect(bloc.state.settings.audioMode, CompressionAudioMode.remove);

    await bloc.close();
  });

  test('does not add videos already present in the batch', () async {
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(
          path: '/cached/original.mp4',
          name: 'original.mp4',
          size: 100,
          sourceIdentifier: 'gallery-id',
        ),
        PickedVideo(
          path: '/cached/document.mov',
          name: 'document.mov',
          size: 200,
        ),
      ],
      videoCompressorAdapter: _EstimatingCompressor(),
    );

    bloc.add(
      const CompressVideosAdded([
        PickedVideo(
          path: '/cached/original_2.mp4',
          name: 'original.mp4',
          size: 100,
          sourceIdentifier: 'gallery-id',
        ),
        PickedVideo(
          path: '/cached/document_2.mov',
          name: 'document.mov',
          size: 200,
        ),
        PickedVideo(
          path: '/cached/new-document.mov',
          name: 'document.mov',
          size: 300,
        ),
      ]),
    );
    await bloc.stream.firstWhere((state) => state.videos.length != 2);

    expect(bloc.state.videos.map((video) => video.path), [
      '/cached/original.mp4',
      '/cached/document.mov',
      '/cached/new-document.mov',
    ]);

    await bloc.close();
  });

  test(
    'cancelling active compression resets state and calls compressor',
    () async {
      final compressor = _ControlledCompressor();
      final bloc = CompressBloc(
        initialVideos: const [
          PickedVideo(path: '/video.mp4', name: 'video.mp4', size: 100),
        ],
        videoCompressorAdapter: compressor,
      );

      bloc.add(const CompressStarted());
      await bloc.stream.firstWhere(
        (state) => state.status == CompressStatus.processing,
      );
      bloc.add(const CompressCancelled());
      await bloc.stream.firstWhere(
        (state) => state.status == CompressStatus.ready,
      );

      expect(compressor.cancelCalls, 1);
      expect(bloc.state.progress, 0);
      expect(bloc.state.results, isEmpty);
      expect(bloc.state.videoStatuses, const [VideoCompressionStatus.waiting]);

      compressor.completer.complete(const CompressionResult(success: false));
      await bloc.close();
    },
  );

  test('foreground recovery waits for native cancellation', () async {
    final compressor = _DelayedBackgroundCancelCompressor();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/one.mp4', name: 'one.mp4', size: 100),
      ],
      videoCompressorAdapter: compressor,
    );
    addTearDown(() async {
      compressor.release();
      await bloc.close();
    });
    bloc.add(const CompressStarted());
    await compressor.firstStarted.future;
    bloc.add(const CompressBackgrounded());
    await compressor.cancellationStarted.future;

    bloc.add(const CompressForegroundResumed());
    await Future<void>.delayed(const Duration(milliseconds: 800));
    expect(compressor.runs, hasLength(1));
    compressor.releaseCancellation.complete();
    await compressor.secondStarted.future;
    compressor.runs.last.complete(const CompressionResult(success: false));
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );
  });

  test('foreground recovery does not restart after rebackgrounding', () async {
    final compressor = _DelayedBackgroundCancelCompressor();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/one.mp4', name: 'one.mp4', size: 100),
      ],
      videoCompressorAdapter: compressor,
    );
    addTearDown(() async {
      compressor.release();
      await bloc.close();
    });
    bloc.add(const CompressStarted());
    await compressor.firstStarted.future;
    bloc.add(const CompressBackgrounded());
    await compressor.cancellationStarted.future;

    compressor.releaseCancellation.complete();
    await compressor.cancellationFinished.future;
    bloc.add(const CompressForegroundResumed());
    await Future<void>.delayed(Duration.zero);
    bloc.add(const CompressBackgrounded());
    await Future<void>.delayed(const Duration(milliseconds: 800));
    expect(compressor.runs, hasLength(1));
    bloc.add(const CompressForegroundResumed());
    await compressor.secondStarted.future;
    compressor.runs.last.complete(const CompressionResult(success: false));
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );
  });

  test(
    'stale foreground recovery cannot restart a newer compression run',
    () async {
      final compressor = _DelayedBackgroundCancelCompressor();
      final bloc = CompressBloc(
        initialVideos: const [
          PickedVideo(path: '/one.mp4', name: 'one.mp4', size: 100),
        ],
        videoCompressorAdapter: compressor,
      );
      addTearDown(() async {
        compressor.release();
        await bloc.close();
      });
      bloc.add(const CompressStarted());
      await compressor.firstStarted.future;
      bloc.add(const CompressBackgrounded());
      await compressor.cancellationStarted.future;

      compressor.releaseCancellation.complete();
      await compressor.cancellationFinished.future;
      bloc.add(const CompressForegroundResumed());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const CompressCancelled());
      await bloc.stream.firstWhere(
        (state) => state.status == CompressStatus.ready,
      );
      bloc.add(const CompressStarted());
      await compressor.secondStarted.future;
      await Future<void>.delayed(const Duration(milliseconds: 800));
      expect(compressor.runs, hasLength(2));
      compressor.runs.last.complete(const CompressionResult(success: false));
      await bloc.stream.firstWhere(
        (state) => state.status == CompressStatus.done,
      );
    },
  );

  test(
    'statistics finish before releasing the grant or starting another batch',
    () async {
      final background = _BackgroundService()..grant.complete(true);
      final write = Completer<void>();
      final bloc = CompressBloc(
        initialVideos: const [
          PickedVideo(path: '/ok.mp4', name: 'ok.mp4', size: 100),
        ],
        videoCompressorAdapter: _MixedCompressor(),
        backgroundCompressionService: background,
        recordCompressions: ({required videoCount, required savedBytes}) =>
            write.future,
      );
      addTearDown(() async {
        if (!write.isCompleted) write.complete();
        await bloc.close();
      });
      bloc.add(const CompressStarted());
      await bloc.stream.firstWhere((s) => s.status == CompressStatus.done);
      final next = bloc.stream.firstWhere(
        (s) => s.status == CompressStatus.processing,
      );
      bloc.add(const CompressStarted());
      await Future<void>.delayed(Duration.zero);
      expect(background.completions, isEmpty);
      expect(background.starts, 1);
      write.complete();
      await next;
      expect(background.completions.first, isTrue);
      expect(background.starts, 2);
    },
  );

  test(
    'closing during a statistics write waits and releases the grant once even on write failure',
    () async {
      final background = _BackgroundService()..grant.complete(true);
      final write = Completer<void>();
      final bloc = CompressBloc(
        initialVideos: const [
          PickedVideo(path: '/ok.mp4', name: 'ok.mp4', size: 100),
        ],
        videoCompressorAdapter: _MixedCompressor(),
        backgroundCompressionService: background,
        recordCompressions: ({required videoCount, required savedBytes}) =>
            write.future,
      );
      bloc.add(const CompressStarted());
      await bloc.stream.firstWhere((s) => s.status == CompressStatus.done);
      final closing = bloc.close();
      await Future<void>.delayed(Duration.zero);
      expect(background.completions, isEmpty);
      write.completeError(StateError('write failed'));
      await closing;
      expect(background.completions, [true]);
    },
  );

  test('restarting during finalization replaces the last failure', () async {
    final gate = Completer<void>();
    final awake = _FakeScreenAwakeService()..disableGate = gate;
    final background = _BackgroundService()..grant.complete(false);
    final compressor = _FailingCompressor();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/one.mp4', name: 'one.mp4', size: 100),
        PickedVideo(path: '/two.mp4', name: 'two.mp4', size: 100),
      ],
      videoCompressorAdapter: compressor,
      backgroundCompressionService: background,
      screenAwakeService: awake,
    );
    addTearDown(() async {
      if (!gate.isCompleted) gate.complete();
      await bloc.close();
    });
    bloc.add(const CompressStarted());
    final firstRun = await bloc.stream.firstWhere((s) => s.results.length == 2);
    await awake.disabling.future;
    compressor.message =
        'Not enough free storage space: needs about 850 MB, 320 MB available.';
    bloc.add(const CompressBackgrounded());
    await background.firstFinish.future;
    gate.complete();
    bloc.add(const CompressForegroundResumed());
    final done = await bloc.stream.firstWhere(
      (s) => s.status == CompressStatus.done,
    );
    expect(done.results, hasLength(2));
    expect(done.results.first, same(firstRun.results.first));
    expect(done.results[1].result.failure, isA<InsufficientSpace>());
  });

  test('a batch resumed during finalization records statistics once', () async {
    SharedPreferences.setMockInitialValues({});
    final gate = Completer<void>();
    final awake = _FakeScreenAwakeService()..disableGate = gate;
    final background = _BackgroundService()..grant.complete(false);
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/ok-one.mp4', name: 'one.mp4', size: 100),
        PickedVideo(path: '/ok-two.mp4', name: 'two.mp4', size: 100),
      ],
      videoCompressorAdapter: _MixedCompressor(),
      backgroundCompressionService: background,
      screenAwakeService: awake,
    );
    addTearDown(() async {
      if (!gate.isCompleted) gate.complete();
      if (!bloc.isClosed) await bloc.close();
    });

    bloc.add(const CompressStarted());
    await awake.disabling.future;
    expect(bloc.state.successResults, hasLength(2));
    bloc.add(const CompressBackgrounded());
    await background.firstFinish.future;
    gate.complete();

    final done = bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );
    bloc.add(const CompressForegroundResumed());
    expect((await done).successResults, hasLength(2));
    await bloc.close();

    final stats = await AppStatsService.load();
    expect(stats.compressedVideos, 2);
    expect(stats.savedBytes, 120);
  });

  test('iOS background recovery retries only the interrupted video', () async {
    final compressor = _IosRecoveryCompressor();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/one.mp4', name: 'one.mp4', size: 100),
        PickedVideo(path: '/two.mp4', name: 'two.mp4', size: 100),
      ],
      videoCompressorAdapter: compressor,
    );

    bloc.add(const CompressStarted());
    while (compressor.calls.length < 2) {
      await Future<void>.delayed(Duration.zero);
    }
    bloc.add(const CompressBackgrounded());
    while (compressor.cancelCalls < 1) {
      await Future<void>.delayed(Duration.zero);
    }
    bloc.add(const CompressForegroundResumed());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );

    expect(compressor.calls, ['/one.mp4', '/two.mp4', '/two.mp4']);
    expect(compressor.cancelCalls, 1);
    expect(bloc.state.results, hasLength(2));
    await bloc.close();
  });

  test('deletes successful originals through platform identifiers', () async {
    final files = _SavingFileAdapter();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(
          path: '/ok.mp4',
          name: 'video.mp4',
          size: 100,
          sourceIdentifier: 'photos-id',
          canPreserveMetadata: true,
          canDeleteOriginal: true,
        ),
      ],
      videoFileAdapter: files,
      videoCompressorAdapter: _MixedCompressor(),
    );

    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );
    bloc.add(
      const CompressResultsSaved(
        preserveMetadataSourceIdentifiers: {'photos-id'},
        deleteSourceIdentifiers: {'photos-id'},
      ),
    );
    await bloc.stream.firstWhere((state) => state.deletedOriginalCount == 1);

    expect(files.deletedIdentifiers, ['photos-id']);
    expect(files.calls, ['replace:photos-id', 'delete:photos-id']);
    await bloc.close();
  });

  test('preserves metadata without deleting the original', () async {
    final files = _SavingFileAdapter();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(
          path: '/ok.mp4',
          name: 'video.mp4',
          size: 100,
          sourceIdentifier: 'photos-id',
          canPreserveMetadata: true,
          captureDate: '2026-09-10T08:00:00Z',
          latitude: 37.3317,
          longitude: -122.0301,
        ),
      ],
      videoFileAdapter: files,
      videoCompressorAdapter: _MixedCompressor(),
    );

    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );
    bloc.add(
      const CompressResultsSaved(
        preserveMetadataSourceIdentifiers: {'photos-id'},
      ),
    );
    await bloc.stream.firstWhere((state) => state.savedVideoCount == 1);

    expect(files.calls, ['replace:photos-id']);
    expect(files.captureDate, '2026-09-10T08:00:00Z');
    expect(files.latitude, 37.3317);
    expect(files.longitude, -122.0301);
    expect(bloc.state.isSaved, isTrue);
    bloc.add(const CompressMessagesCleared());
    await bloc.stream.firstWhere((state) => state.savedVideoCount == null);
    expect(bloc.state.isSaved, isTrue);
    await bloc.close();
  });

  test('does not save or delete the same replacement twice', () async {
    final files = _UnavailableAfterDeleteFileAdapter();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(
          path: '/ok.mp4',
          name: 'video.mp4',
          size: 100,
          sourceIdentifier: 'photos-id',
          canDeleteOriginal: true,
        ),
      ],
      videoFileAdapter: files,
      videoCompressorAdapter: _MixedCompressor(),
    );

    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );
    bloc.add(
      const CompressResultsSaved(
        preserveMetadataSourceIdentifiers: {'photos-id'},
        deleteSourceIdentifiers: {'photos-id'},
      ),
    );
    await bloc.stream.firstWhere((state) => state.deletedOriginalCount == 1);
    bloc.add(const CompressMessagesCleared());
    await bloc.stream.firstWhere((state) => state.savedVideoCount == null);

    final repeatedSaveFinished = bloc.stream.firstWhere(
      (state) => !state.isSaving && state.saveError == null,
    );
    bloc.add(
      const CompressResultsSaved(
        preserveMetadataSourceIdentifiers: {'photos-id'},
        deleteSourceIdentifiers: {'photos-id'},
      ),
    );
    await repeatedSaveFinished;

    expect(files.calls, ['replace:photos-id', 'delete:photos-id']);
    expect(bloc.state.saveError, isNull);
    await bloc.close();
  });

  test('does not delete originals when saving fails', () async {
    final files = _FailingSaveFileAdapter();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(
          path: '/ok.mp4',
          name: 'video.mp4',
          size: 100,
          sourceIdentifier: 'photos-id',
          canDeleteOriginal: true,
        ),
      ],
      videoFileAdapter: files,
      videoCompressorAdapter: _MixedCompressor(),
    );

    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );
    bloc.add(
      const CompressResultsSaved(
        preserveMetadataSourceIdentifiers: {'photos-id'},
        deleteSourceIdentifiers: {'photos-id'},
      ),
    );
    await bloc.stream.firstWhere((state) => state.saveError != null);

    expect(files.deletedIdentifiers, isEmpty);
    expect(bloc.state.isSaved, isFalse);
    await bloc.close();
  });

  test(
    'reports metadata warning after verified replacement and deletion',
    () async {
      final files = _WarningSaveFileAdapter();
      final bloc = CompressBloc(
        initialVideos: const [
          PickedVideo(
            path: '/ok.mp4',
            name: 'video.mp4',
            size: 100,
            sourceIdentifier: 'photos-id',
            canDeleteOriginal: true,
          ),
        ],
        videoFileAdapter: files,
        videoCompressorAdapter: _MixedCompressor(),
      );

      bloc.add(const CompressStarted());
      await bloc.stream.firstWhere(
        (state) => state.status == CompressStatus.done,
      );
      bloc.add(
        const CompressResultsSaved(
          preserveMetadataSourceIdentifiers: {'photos-id'},
          deleteSourceIdentifiers: {'photos-id'},
        ),
      );
      await bloc.stream.firstWhere((state) => state.deletedOriginalCount == 1);

      expect(bloc.state.metadataError, 'favorite_unavailable');
      expect(files.calls, ['replace:photos-id', 'delete:photos-id']);
      await bloc.close();
    },
  );

  test('allows saving another copy after success', () async {
    final files = _SavingFileAdapter();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(
          path: '/ok.mp4',
          name: 'video.mp4',
          size: 100,
          sourceIdentifier: 'picker-uri',
        ),
      ],
      videoFileAdapter: files,
      videoCompressorAdapter: _MixedCompressor(),
    );

    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );
    expect(bloc.state.hasUnsavedResults, isTrue);
    bloc.add(const CompressResultsSaved());
    await bloc.stream.firstWhere((state) => state.savedVideoCount == 1);
    expect(bloc.state.hasUnsavedResults, isFalse);
    final savedAgain = bloc.stream.firstWhere(
      (state) => state.savedVideoCount == 1 && !state.isSaving,
    );
    bloc.add(const CompressResultsSaved());
    await savedAgain;

    expect(files.deletedIdentifiers, isEmpty);
    expect(files.calls, ['save:/ok-small.mp4', 'save:/ok-small.mp4']);
    await bloc.close();
  });

  test('deletes only selected original identifiers', () async {
    final files = _SavingFileAdapter();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(
          path: '/ok-one.mp4',
          name: 'one.mp4',
          size: 100,
          sourceIdentifier: 'one-id',
          canDeleteOriginal: true,
        ),
        PickedVideo(
          path: '/ok-two.mp4',
          name: 'two.mp4',
          size: 100,
          sourceIdentifier: 'two-id',
          canDeleteOriginal: true,
        ),
      ],
      videoFileAdapter: files,
      videoCompressorAdapter: _MixedCompressor(),
    );

    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );
    bloc.add(
      const CompressResultsSaved(
        preserveMetadataSourceIdentifiers: {'two-id'},
        deleteSourceIdentifiers: {'two-id'},
      ),
    );
    await bloc.stream.firstWhere((state) => state.deletedOriginalCount == 1);

    expect(files.deletedIdentifiers, ['two-id']);
    expect(files.calls, [
      'save:/ok-small.mp4',
      'replace:two-id',
      'delete:two-id',
    ]);
    await bloc.close();
  });

  test(
    'selecting a target keeps HDR discovery without replacing the limit',
    () async {
      final compressor = _QueuedEstimatingCompressor();
      final bloc = CompressBloc(
        initialVideos: const [
          PickedVideo(path: '/hdr.mp4', name: 'hdr.mp4', size: 100),
        ],
        videoCompressorAdapter: compressor,
      );
      addTearDown(() async {
        compressor.unblock();
        await bloc.close();
      });
      await compressor.firstStarted.future;
      bloc.add(
        const CompressSettingsChanged(CompressionSettings(targetBytes: 40)),
      );
      final selected = await bloc.stream.firstWhere(
        (s) => s.settings.targetBytes == 40,
      );
      expect(selected.estimatedSize, 40);
      expect(selected.isEstimating, isFalse);
      final discovered = bloc.stream.firstWhere((s) => s.hasHdrVideos);
      compressor.releaseFirst.complete();
      compressor.unblock();
      final ready = await discovered.timeout(const Duration(seconds: 2));
      expect(ready.estimatedSize, 40);
      expect(ready.isEstimating, isFalse);
    },
  );

  test('early cancellation restores HDR discovery with a new limit', () async {
    final compressor = _QueuedEstimatingCompressor();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/hdr.mp4', name: 'hdr.mp4', size: 100),
      ],
      videoCompressorAdapter: compressor,
    );
    addTearDown(() async {
      if (!compressor.releaseFirst.isCompleted) {
        compressor.releaseFirst.complete();
      }
      compressor.unblock();
      compressor.completer.complete(const CompressionResult(success: false));
      await bloc.close();
    });
    await compressor.firstStarted.future;
    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere((s) => s.status == CompressStatus.processing);
    bloc.add(const CompressCancelled());
    await bloc.stream.firstWhere((s) => s.status == CompressStatus.ready);
    bloc.add(
      const CompressSettingsChanged(CompressionSettings(targetBytes: 40)),
    );
    await bloc.stream.firstWhere((s) => s.settings.targetBytes == 40);
    final discovered = bloc.stream.firstWhere((s) => s.hasHdrVideos);
    compressor.releaseFirst.complete();
    final ready = await discovered.timeout(const Duration(seconds: 2));
    expect(ready.estimatedSize, 40);
    expect(compressor.calls, 2);
  });

  test('marks HDR videos from the size estimate', () async {
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/clip.mp4', name: 'clip.mp4', size: 17),
        PickedVideo(path: '/hdr.mp4', name: 'hdr.mp4', size: 17),
      ],
      videoCompressorAdapter: _EstimatingCompressor(),
    );

    await bloc.stream.firstWhere((state) => state.hasHdrVideos);
    expect(bloc.state.hdrFlags, [false, true]);
    await bloc.close();
  });

  test(
    'keeps HDR flags found during compression without an estimate',
    () async {
      final bloc = CompressBloc(
        initialVideos: const [
          PickedVideo(path: '/hdr.mp4', name: 'hdr.mp4', size: 17),
          PickedVideo(path: '/plain.mp4', name: 'plain.mp4', size: 17),
        ],
        videoCompressorAdapter: _ResultHdrCompressor(),
      );

      bloc.add(const CompressStarted());
      await bloc.stream.firstWhere(
        (state) => state.status == CompressStatus.done,
      );
      expect(bloc.state.hdrFlags, [true, false]);
      expect(bloc.state.results, hasLength(2));
      expect(bloc.state.videoStatuses, [
        VideoCompressionStatus.skipped,
        VideoCompressionStatus.skipped,
      ]);
      await bloc.close();
    },
  );

  test('uses platform compression estimate', () async {
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/video.mp4', name: 'video.mp4', size: 17),
      ],
      videoCompressorAdapter: _EstimatingCompressor(),
    );

    await expectLater(
      bloc.stream,
      emitsThrough(
        predicate<CompressState>((state) => state.estimatedSize == 15),
      ),
    );
    await bloc.close();
  });

  test('keeps previous estimate while settings estimate refreshes', () async {
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/video.mp4', name: 'video.mp4', size: 17),
      ],
      videoCompressorAdapter: _EstimatingCompressor(),
    );

    await bloc.stream.firstWhere((state) => state.estimatedSize == 15);
    bloc.add(const CompressSettingsChanged(CompressionSettings(crf: 34)));
    final changed = await bloc.stream.firstWhere(
      (state) => state.settings.crf == 34,
    );

    expect(changed.estimatedSize, 15);
    await bloc.close();
  });

  test(
    'latest estimate skips stale work for a batch over 100 videos',
    () async {
      final compressor = _QueuedEstimatingCompressor();
      final bloc = CompressBloc(
        initialVideos: List.generate(
          101,
          (index) => PickedVideo(
            path: '/video-$index.mp4',
            name: 'video-$index.mp4',
            size: 100,
          ),
        ),
        videoCompressorAdapter: compressor,
      );
      addTearDown(() async {
        compressor.unblock();
        await bloc.close();
      });

      await compressor.firstStarted.future;
      bloc.add(const CompressSettingsChanged(CompressionSettings(crf: 34)));
      final changed = await bloc.stream.firstWhere(
        (state) => state.settings.crf == 34,
      );
      expect(changed.isEstimating, isTrue);
      await Future<void>.delayed(const Duration(milliseconds: 150));
      compressor.releaseFirst.complete();

      final estimated = await bloc.stream
          .firstWhere((state) => state.estimatedSize == 34)
          .timeout(const Duration(milliseconds: 500));
      expect(estimated.isEstimating, isFalse);
      expect(compressor.calls, 2);
    },
  );

  test('keeps screen awake while compression is active', () async {
    final settings = AppSettingsService.instance;
    final previous = settings.preventScreenSleep;
    settings.preventScreenSleep = true;
    addTearDown(() => settings.preventScreenSleep = previous);

    final compressor = _ControlledCompressor();
    final screenAwake = _FakeScreenAwakeService();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/video.mp4', name: 'video.mp4', size: 100),
      ],
      videoCompressorAdapter: compressor,
      screenAwakeService: screenAwake,
    );

    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.processing,
    );
    expect(screenAwake.calls, [true]);

    compressor.completer.complete(
      const CompressionResult(
        success: true,
        originalSize: 100,
        outputSize: 40,
        outputPath: '/small.mp4',
      ),
    );
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );

    expect(screenAwake.calls, [true, false]);
    await bloc.close();
  });

  test('does not keep screen awake when setting is off', () async {
    final settings = AppSettingsService.instance;
    final previous = settings.preventScreenSleep;
    settings.preventScreenSleep = false;
    addTearDown(() => settings.preventScreenSleep = previous);

    final screenAwake = _FakeScreenAwakeService();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/ok.mp4', name: 'ok.mp4', size: 100),
      ],
      videoCompressorAdapter: _MixedCompressor(),
      screenAwakeService: screenAwake,
    );

    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );

    expect(screenAwake.calls, isEmpty);
    await bloc.close();
  });

  test('no-saving results are not treated as compressed videos', () {
    final state = CompressState.initial(const []).copyWith(
      results: const [
        CompressedVideo(
          source: PickedVideo(path: '/same.mp4', name: 'same.mp4', size: 100),
          result: CompressionResult(
            success: false,
            originalSize: 100,
            outputSize: 100,
          ),
        ),
      ],
    );

    expect(state.successResults, isEmpty);
    expect(state.successfulOutputPaths, isEmpty);
  });

  test('saved size only compares successfully compressed videos', () {
    final state = CompressState.initial(const []).copyWith(
      results: const [
        CompressedVideo(
          source: PickedVideo(path: '/ok.mp4', name: 'ok.mp4', size: 100),
          result: CompressionResult(
            success: true,
            originalSize: 0,
            outputSize: 40,
          ),
        ),
        CompressedVideo(
          source: PickedVideo(
            path: '/failed.mp4',
            name: 'failed.mp4',
            size: 500,
          ),
          result: CompressionResult(success: false),
        ),
      ],
    );

    expect(state.resultsOriginalSize - state.compressedSize, 60);
  });

  test('processing display progress hides stale 100 before first result', () {
    final state = CompressState.initial(const [
      PickedVideo(path: '/video.mp4', name: 'video.mp4', size: 100),
    ]).copyWith(status: CompressStatus.processing, progress: 1);

    expect(state.displayProgress, 0);
  });

  test('compression errors finish with a failed result', () async {
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/video.mp4', name: 'video.mp4', size: 100),
      ],
      videoCompressorAdapter: _FailingCompressor(),
    );

    bloc.add(const CompressStarted());
    await expectLater(
      bloc.stream,
      emitsThrough(
        isA<CompressState>()
            .having((state) => state.status, 'status', CompressStatus.done)
            .having((state) => state.successResults, 'successResults', isEmpty)
            .having(
              (state) => state.compressionError,
              'compressionError',
              isNotNull,
            )
            .having((state) => state.videoStatuses, 'videoStatuses', const [
              VideoCompressionStatus.failed,
            ]),
      ),
    );
    await bloc.close();
  });

  test('mixed compression keeps per-video statuses', () async {
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/ok.mp4', name: 'ok.mp4', size: 100),
        PickedVideo(path: '/same.mp4', name: 'same.mp4', size: 100),
      ],
      videoCompressorAdapter: _MixedCompressor(),
    );

    bloc.add(const CompressStarted());
    await expectLater(
      bloc.stream,
      emitsThrough(
        isA<CompressState>()
            .having((state) => state.status, 'status', CompressStatus.done)
            .having((state) => state.progress, 'progress', 1)
            .having((state) => state.videoStatuses, 'videoStatuses', const [
              VideoCompressionStatus.compressed,
              VideoCompressionStatus.skipped,
            ]),
      ),
    );
    await bloc.close();
  });

  test('current video status changes while compression is running', () async {
    final compressor = _ControlledCompressor();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/video.mp4', name: 'video.mp4', size: 100),
      ],
      videoCompressorAdapter: compressor,
    );

    bloc.add(const CompressStarted());
    await expectLater(
      bloc.stream,
      emitsThrough(
        isA<CompressState>().having(
          (state) => state.videoStatuses,
          'videoStatuses',
          const [VideoCompressionStatus.processing],
        ),
      ),
    );

    compressor.completer.complete(
      const CompressionResult(
        success: true,
        originalSize: 100,
        outputSize: 40,
        outputPath: '/small.mp4',
      ),
    );
    await bloc.close();
  });

  test('stale progress from previous run is ignored', () async {
    final compressor = _StaleProgressCompressor();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/video.mp4', name: 'video.mp4', size: 100),
      ],
      videoCompressorAdapter: compressor,
    );

    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) => state.status == CompressStatus.done,
    );

    bloc.add(const CompressStarted());
    await bloc.stream.firstWhere(
      (state) =>
          state.status == CompressStatus.processing &&
          state.compressionRunId == 2,
    );

    expect(bloc.state.progress, 0);
    compressor.staleProgress?.call(0.8);
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.progress, 0);

    compressor.secondRun.complete(
      const CompressionResult(
        success: true,
        originalSize: 100,
        outputSize: 40,
        outputPath: '/small-2.mp4',
      ),
    );
    await bloc.close();
  });

  test('overall progress is weighted by video size', () async {
    final compressor = _WeightedProgressCompressor();
    final bloc = CompressBloc(
      initialVideos: const [
        PickedVideo(path: '/small.mp4', name: 'small.mp4', size: 100),
        PickedVideo(path: '/large.mp4', name: 'large.mp4', size: 300),
      ],
      videoCompressorAdapter: compressor,
    );

    bloc.add(const CompressStarted());
    await compressor.firstStarted.future;
    compressor.firstProgress!(0.5);
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.progress, 0.125);
    expect(bloc.state.currentVideoProgress, 0.5);
    compressor.firstProgress!(0.25);
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.progress, 0.125);
    expect(bloc.state.currentVideoProgress, 0.5);
    compressor.firstResult.complete(const CompressionResult(success: false));
    await bloc.close();
  });
}
