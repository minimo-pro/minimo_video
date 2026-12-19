import '../domain/compression_result.dart';
import '../domain/compression_settings.dart';
import '../domain/picked_video.dart';

enum CompressStatus { ready, processing, done }

enum VideoCompressionStatus { waiting, processing, compressed, skipped, failed }

class CompressedVideo {
  final PickedVideo source;
  final CompressionResult result;

  const CompressedVideo({required this.source, required this.result});
}

class CompressState {
  final CompressStatus status;
  final bool canCompressInBackground;
  final List<PickedVideo> videos;
  final List<String?> thumbnailPaths;
  final List<VideoCompressionStatus> videoStatuses;
  final Set<String> hdrVideoPaths;
  final List<CompressedVideo> results;
  final int compressionRunId;
  final int processingIndex;
  final double progress;
  final double currentVideoProgress;
  final Duration elapsed;
  final CompressionSettings settings;
  final int? estimatedSize;
  final bool isEstimating;
  final bool isSaving;
  final bool isSaved;
  final int? savedVideoCount;
  final int? deletedOriginalCount;
  final Object? saveError;
  final Object? deleteError;
  final Object? metadataError;
  final Object? compressionError;

  const CompressState({
    required this.status,
    this.canCompressInBackground = false,
    required this.videos,
    required this.thumbnailPaths,
    required this.videoStatuses,
    this.hdrVideoPaths = const {},
    required this.results,
    required this.compressionRunId,
    required this.processingIndex,
    required this.progress,
    this.currentVideoProgress = 0,
    required this.elapsed,
    required this.settings,
    this.estimatedSize,
    this.isEstimating = false,
    required this.isSaving,
    this.isSaved = false,
    this.savedVideoCount,
    this.deletedOriginalCount,
    this.saveError,
    this.deleteError,
    this.metadataError,
    this.compressionError,
  });

  factory CompressState.initial(
    List<PickedVideo> videos, {
    CompressionSettings settings = const CompressionSettings(),
  }) {
    return CompressState(
      status: CompressStatus.ready,
      videos: List.unmodifiable(videos),
      thumbnailPaths: List.unmodifiable(
        List<String?>.filled(videos.length, null),
      ),
      videoStatuses: List.unmodifiable(
        List<VideoCompressionStatus>.filled(
          videos.length,
          VideoCompressionStatus.waiting,
        ),
      ),
      results: const [],
      compressionRunId: 0,
      processingIndex: 0,
      progress: 0,
      currentVideoProgress: 0,
      elapsed: Duration.zero,
      settings: settings,
      estimatedSize: null,
      isEstimating: videos.isNotEmpty,
      isSaving: false,
    );
  }

  bool get showSettings => videos.isNotEmpty && status == CompressStatus.ready;

  bool get hasHdrVideos =>
      videos.any((video) => hdrVideoPaths.contains(video.path));

  List<bool> get hdrFlags =>
      videos.map((video) => hdrVideoPaths.contains(video.path)).toList();

  bool get hasUnsavedResults =>
      status == CompressStatus.done && successResults.isNotEmpty && !isSaved;

  double get displayProgress {
    if (status == CompressStatus.processing &&
        results.isEmpty &&
        progress >= 1) {
      return 0;
    }
    return progress.clamp(0.0, 1.0);
  }

  bool canTarget(int bytes) =>
      bytes > 0 && videos.any((video) => video.size > bytes);

  int? get targetTotal {
    final limit = settings.targetBytes;
    if (limit == null || !canTarget(limit)) return null;
    return videos.fold<int>(
      0,
      (sum, video) => sum + video.size.clamp(0, limit),
    );
  }

  int get totalOriginalSize {
    return videos.fold<int>(0, (sum, video) => sum + video.size);
  }

  List<CompressedVideo> get successResults {
    return results.where((item) => item.result.success).toList();
  }

  int get resultsOriginalSize {
    return successResults.fold<int>(
      0,
      (sum, item) =>
          sum +
          ((item.result.originalSize ?? 0) > 0
              ? item.result.originalSize!
              : item.source.size),
    );
  }

  int get compressedSize {
    return successResults.fold<int>(
      0,
      (sum, item) => sum + (item.result.outputSize ?? 0),
    );
  }

  List<String> get successfulOutputPaths {
    return successResults
        .map((item) => item.result.outputPath)
        .whereType<String>()
        .toList();
  }

  bool get usedCodecFallback {
    return settings.codec == CompressionCodec.hevc &&
        successResults.any(
          (item) => item.result.usedCodec == CompressionCodec.h264,
        );
  }

  CompressState copyWith({
    CompressStatus? status,
    bool? canCompressInBackground,
    List<PickedVideo>? videos,
    List<String?>? thumbnailPaths,
    List<VideoCompressionStatus>? videoStatuses,
    Set<String>? hdrVideoPaths,
    List<CompressedVideo>? results,
    int? compressionRunId,
    int? processingIndex,
    double? progress,
    double? currentVideoProgress,
    Duration? elapsed,
    CompressionSettings? settings,
    int? estimatedSize,
    bool? isEstimating,
    bool? isSaving,
    bool? isSaved,
    int? savedVideoCount,
    int? deletedOriginalCount,
    Object? saveError,
    Object? deleteError,
    Object? metadataError,
    Object? compressionError,
    bool clearSaveNotification = false,
    bool clearCompressionError = false,
    bool clearEstimatedSize = false,
  }) {
    return CompressState(
      status: status ?? this.status,
      canCompressInBackground:
          canCompressInBackground ?? this.canCompressInBackground,
      videos: videos == null ? this.videos : List.unmodifiable(videos),
      thumbnailPaths: thumbnailPaths == null
          ? this.thumbnailPaths
          : List.unmodifiable(thumbnailPaths),
      videoStatuses: videoStatuses == null
          ? this.videoStatuses
          : List.unmodifiable(videoStatuses),
      hdrVideoPaths: hdrVideoPaths == null
          ? this.hdrVideoPaths
          : Set.unmodifiable(hdrVideoPaths),
      results: results == null ? this.results : List.unmodifiable(results),
      compressionRunId: compressionRunId ?? this.compressionRunId,
      processingIndex: processingIndex ?? this.processingIndex,
      progress: progress ?? this.progress,
      currentVideoProgress: currentVideoProgress ?? this.currentVideoProgress,
      elapsed: elapsed ?? this.elapsed,
      settings: settings ?? this.settings,
      estimatedSize: clearEstimatedSize
          ? estimatedSize
          : estimatedSize ?? this.estimatedSize,
      isEstimating: isEstimating ?? this.isEstimating,
      isSaving: isSaving ?? this.isSaving,
      isSaved: isSaved ?? this.isSaved,
      savedVideoCount: clearSaveNotification
          ? savedVideoCount
          : savedVideoCount ?? this.savedVideoCount,
      deletedOriginalCount: clearSaveNotification
          ? deletedOriginalCount
          : deletedOriginalCount ?? this.deletedOriginalCount,
      saveError: clearSaveNotification
          ? saveError
          : saveError ?? this.saveError,
      deleteError: clearSaveNotification
          ? deleteError
          : deleteError ?? this.deleteError,
      metadataError: clearSaveNotification
          ? metadataError
          : metadataError ?? this.metadataError,
      compressionError: clearCompressionError
          ? compressionError
          : compressionError ?? this.compressionError,
    );
  }
}
