import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:light_compressor_v2/light_compressor_v2.dart' as light;
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../domain/compression_result.dart';
import '../domain/compression_settings.dart';
import '../../../services/app_settings_service.dart';

class VideoCompressorAdapter {
  static const _channel = MethodChannel('minimo_video/videos');
  final light.LightCompressor _compressor = light.LightCompressor();
  Future<void> _preparation = Future.value();
  var _cancelGeneration = 0;
  Future<CompressionResult>? _activeCompression;

  VideoCompressorAdapter();

  // The plugin reports storage requirements only in the OnFailure message.
  static final _spaceError = RegExp(
    r'Not enough free storage space: needs about (\d+) MB, (\d+) MB available',
  );

  static CompressionFailure? failureFor(Object error) {
    if (error is TargetSizeUnreachable) return error;
    if (error is light.UnsupportedVideoException) return UnsupportedVideo();
    if (error is light.VideoNotFoundException ||
        error is light.PermissionDeniedException ||
        error is light.MediaInfoException ||
        error is PathNotFoundException) {
      return UnreadableVideo();
    }
    if (error is StateError) {
      final match = _spaceError.firstMatch(error.message);
      if (match != null) return InsufficientSpace(match[1]!, match[2]!);
    }
    return null;
  }

  Future<CompressionResult> compress(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    bool addKompressoPrefix = true,
    void Function(double progress)? onProgress,
  }) async {
    final operation = _compressPrepared(
      inputPath,
      originalName,
      settings,
      addKompressoPrefix: addKompressoPrefix,
      onProgress: onProgress,
    );
    _activeCompression = operation;
    try {
      return await operation;
    } finally {
      if (identical(_activeCompression, operation)) _activeCompression = null;
    }
  }

  Future<CompressionResult> _compressPrepared(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    required bool addKompressoPrefix,
    void Function(double progress)? onProgress,
  }) async {
    final cancelGeneration = _cancelGeneration;
    await _preparation;
    if (cancelGeneration != _cancelGeneration) {
      throw StateError('Video compression cancelled');
    }
    final limit = settings.targetBytes;
    if (limit != null) {
      final original = await File(inputPath).length();
      if (original <= limit) {
        return CompressionResult(success: false, originalSize: original);
      }
      final info = await _compressor.getMediaInfo(inputPath);
      final duration = info.duration?.inMilliseconds ?? 0;
      if (duration <= 0 || limit <= 0) {
        throw StateError('Invalid size or duration');
      }
      // Reserve 5% for container overhead and encoder variance, then AAC audio.
      final audioReserveMbps = settings.audioMode == CompressionAudioMode.stereo
          ? 0.128
          : 0.0;
      final bitrate = limit * 8 * 0.95 / duration / 1000 - audioReserveMbps;
      if (bitrate <= 0) throw TargetSizeUnreachable();
      settings = settings.copyWith(
        videoBitrateMbps: bitrate.clamp(0.1, 20.0),
        resolution: switch (bitrate) {
          < 0.6 => '640:360',
          < 1.4 => '854:480',
          < 3.5 => '1280:720',
          < 8 => '1920:1080',
          _ => null,
        },
      );
    }
    final outputPath = await _createOutputPath(
      originalName,
      addKompressoPrefix: addKompressoPrefix,
    );
    // Reserve the second half of this video's progress for a possible retry.
    final first = await _compress(
      inputPath,
      outputPath,
      settings,
      cancelGeneration,
      onProgress: limit == null || onProgress == null
          ? onProgress
          : (value) => onProgress(value / 2),
    );
    if (limit == null) return first;
    if (first.success) {
      onProgress?.call(1);
      return first;
    }
    if (first.outputSize == 0) throw StateError('Empty output');
    // Retry once using the actual overshoot of this encoder.
    final firstBitrate = settings.videoBitrateMbps!;
    final retryBitrate = (firstBitrate * limit / first.outputSize! * 0.9).clamp(
      0.1,
      20.0,
    );
    if (retryBitrate >= firstBitrate) throw TargetSizeUnreachable();
    final retry = await _compress(
      inputPath,
      outputPath,
      settings.copyWith(videoBitrateMbps: retryBitrate),
      cancelGeneration,
      onProgress: onProgress == null
          ? null
          : (value) => onProgress(0.5 + value / 2),
    );
    if (!retry.success) throw TargetSizeUnreachable();
    return retry;
  }

  Future<void> cancelCompression() async {
    _cancelGeneration++;
    final active = _activeCompression;
    if (active == null) return;
    await _compressor.cancelCompression();
    try {
      await active;
    } catch (_) {
      // Cancellation and encoder failures still release the active file.
    }
  }

  Future<CompressionResult> _compress(
    String inputPath,
    String outputPath,
    CompressionSettings settings,
    int cancelGeneration, {
    void Function(double progress)? onProgress,
  }) async {
    final stopwatch = Stopwatch()..start();
    final media = await _targetMedia(inputPath, settings.resolution);
    if (cancelGeneration != _cancelGeneration) {
      throw StateError('Video compression cancelled');
    }
    final plan = encodePlan(
      settings,
      outputWidth: media.outputWidth,
      outputHeight: media.outputHeight,
      sourceFrameRate: media.sourceFrameRate,
    );
    final progress = onProgress == null
        ? null
        : _compressor.onProgressUpdated.listen(
            (value) => onProgress((value / 100).clamp(0, 1)),
          );

    // iOS leaves a partial MP4 in native tmp on some failure/cancel paths.
    final nativeOutput = Platform.isIOS
        ? File(path.join(Directory.systemTemp.path, path.basename(outputPath)))
        : null;
    try {
      final result = await _compressor.compressVideo(
        path: inputPath,
        videoQuality: plan.quality,
        videoFormat: plan.format,
        hdrMode: defaultTargetPlatform == TargetPlatform.iOS
            ? light.HdrMode.keep
            : light.HdrMode.toSdr,
        isMinBitrateCheckEnabled: false,
        disableAudio: settings.audioMode == CompressionAudioMode.remove,
        audio: settings.audioMode == CompressionAudioMode.stereo
            ? const light.AudioConfig(bitrate: 128000)
            : null,
        video: light.Video(
          videoName: path.basenameWithoutExtension(outputPath),
          keepOriginalResolution: settings.resolution == null,
          videoBitrateInMbps: plan.bitrateMbps,
          videoFps: plan.frameRate,
          videoWidth: media.videoWidth,
          videoHeight: media.videoHeight,
        ),
        android: light.AndroidConfig(isSharedStorage: false),
        ios: light.IOSConfig(saveInGallery: false),
        background: const light.BackgroundConfig(
          notificationTitle: 'minimo · compression',
        ),
      );
      if (result is light.OnFailure) throw StateError(result.message);
      if (result is light.OnCancelled) {
        throw StateError('Video compression cancelled');
      }
      if (result is! light.OnSuccess) {
        throw StateError('Video compression failed');
      }

      final originalSize = await File(inputPath).length();
      final outputFile = File(result.destinationPath);
      final outputSize = await outputFile.length();
      final limit = settings.targetBytes;
      final success = limit == null
          ? isUsefulCompression(originalSize, outputSize)
          : outputSize > 0 && outputSize <= limit;
      final savedFile = success
          ? await _moveToOutputPath(outputFile, outputPath)
          : null;
      if (!success) await outputFile.delete();
      return CompressionResult(
        success: success,
        originalSize: originalSize,
        outputSize: outputSize,
        outputPath: savedFile?.path,
        durationMs: stopwatch.elapsedMilliseconds,
        usedCodec: result.usedFormat == light.VideoFormat.h265
            ? CompressionCodec.hevc
            : CompressionCodec.h264,
        sourceIsHdr: media.isHdr,
        outputIsHdr: result.isHdr,
      );
    } finally {
      await progress?.cancel();
      if (nativeOutput != null) {
        try {
          if (await nativeOutput.exists()) await nativeOutput.delete();
        } on FileSystemException catch (error) {
          debugPrint('Partial output cleanup failed: $error');
        }
      }
    }
  }

  Future<({int? bytes, Set<String> hdrPaths})> estimateCompressedSize(
    Iterable<String> inputPaths,
    CompressionSettings settings, {
    bool Function()? isCancelled,
  }) {
    return _prepare(() async {
      final hdrPaths = <String>{};
      int? total = 0;
      for (final inputPath in inputPaths) {
        if (isCancelled?.call() == true) {
          return (bytes: null, hdrPaths: hdrPaths);
        }
        final media = await _targetMedia(inputPath, settings.resolution);
        if (media.isHdr) hdrPaths.add(inputPath);
        if (isCancelled?.call() == true) {
          return (bytes: null, hdrPaths: hdrPaths);
        }
        if (total == null) continue;
        try {
          final limit = settings.targetBytes;
          if (limit != null) {
            total += (await File(inputPath).length()).clamp(0, limit);
            continue;
          }
          final plan = encodePlan(
            settings,
            outputWidth: media.outputWidth,
            outputHeight: media.outputHeight,
            sourceFrameRate: media.sourceFrameRate,
          );
          final estimate = await _compressor.getCompressionEstimate(
            inputPath,
            videoQuality: plan.quality,
            videoFormat: plan.format,
            keepOriginalResolution: settings.resolution == null,
            videoWidth: media.videoWidth,
            videoHeight: media.videoHeight,
            videoBitrateInMbps: plan.bitrateMbps,
            disableAudio: settings.audioMode == CompressionAudioMode.remove,
          );
          if (isCancelled?.call() == true) {
            return (bytes: null, hdrPaths: hdrPaths);
          }
          final originalSize = await File(inputPath).length();
          total += estimate.estimatedSizeBytes.clamp(0, originalSize);
        } catch (_) {
          total = null;
        }
      }
      return (bytes: total, hdrPaths: hdrPaths);
    });
  }

  static bool isUsefulCompression(int originalSize, int outputSize) {
    return outputSize * 10 <= originalSize * 9;
  }

  static ({
    light.VideoQuality quality,
    light.VideoFormat format,
    double bitrateMbps,
    int? frameRate,
  })
  encodePlan(
    CompressionSettings settings, {
    int? outputWidth,
    int? outputHeight,
    double? sourceFrameRate,
  }) {
    final frameRate = settings.validatedFrameRate;
    return (
      quality: _quality(settings.crf),
      format: settings.codec == CompressionCodec.hevc
          ? light.VideoFormat.h265
          : light.VideoFormat.h264,
      bitrateMbps: settings.effectiveBitrateMbps(
        outputWidth: outputWidth,
        outputHeight: outputHeight,
        sourceFrameRate: sourceFrameRate,
      ),
      frameRate: frameRate,
    );
  }

  Future<String?> createThumbnail(String inputPath) {
    return _prepare(() async {
      // MediaMetadataRetriever cannot decode Dolby Vision on most Android
      // devices; the plugin falls back to the HEVC base layer.
      if (Platform.isAndroid ||
          (Platform.isIOS &&
              path.extension(inputPath).toLowerCase() == '.mkv')) {
        try {
          return await _compressor.getVideoThumbnail(inputPath, quality: 82);
        } catch (_) {}
      }
      try {
        return await _channel.invokeMethod<String>(
          'createThumbnail',
          inputPath,
        );
      } catch (_) {
        return null;
      }
    });
  }

  Future<T> _prepare<T>(Future<T> Function() task) {
    final result = _preparation.then((_) => task());
    _preparation = result.then<void>((_) {}, onError: (_) {});
    return result;
  }

  Future<String> _createOutputPath(
    String originalName, {
    required bool addKompressoPrefix,
  }) async {
    final temporaryDirectory = await getTemporaryDirectory();
    final outputDirectory = Directory(
      path.join(temporaryDirectory.path, 'minimo_video'),
    );
    await outputDirectory.create(recursive: true);

    final appPrefix = AppSettingsService.appPrefix;
    final rawBaseName = path.basenameWithoutExtension(originalName);
    final originalBaseName =
        addKompressoPrefix && rawBaseName.startsWith(appPrefix)
        ? rawBaseName.substring(appPrefix.length)
        : rawBaseName;
    final safeBaseName = originalBaseName
        .replaceAll(RegExp(r'[<>:"/\\|?*\x00-\x1F]'), '_')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    final baseName = safeBaseName.isEmpty ? 'video' : safeBaseName;

    final prefix = addKompressoPrefix ? appPrefix : '';
    final baseBytes = utf8.encode(baseName);
    final prefixLength = utf8.encode(prefix).length;
    String candidateFor(String suffix) {
      final limit = 255 - prefixLength - suffix.length;
      var end = baseBytes.length;
      if (end > limit) {
        end = limit;
        // Back up to a UTF-8 character boundary.
        while ((baseBytes[end] & 0xc0) == 0x80) {
          end--;
        }
      }
      final shortened = utf8.decode(baseBytes.sublist(0, end));
      return path.join(outputDirectory.path, '$prefix$shortened$suffix');
    }

    var candidate = candidateFor('.mp4');
    var duplicateIndex = 2;
    while (await FileSystemEntity.type(candidate) !=
        FileSystemEntityType.notFound) {
      candidate = candidateFor('_$duplicateIndex.mp4');
      duplicateIndex++;
    }
    return candidate;
  }

  Future<File> _moveToOutputPath(File file, String outputPath) async {
    if (file.path == outputPath) return file;
    return file.rename(outputPath);
  }

  static light.VideoQuality _quality(double crf) {
    if (crf <= 22) return light.VideoQuality.very_high;
    if (crf <= 28) return light.VideoQuality.medium;
    if (crf <= 34) return light.VideoQuality.low;
    return light.VideoQuality.very_low;
  }

  static (int?, int?) _parseResolution(String? resolution) {
    if (resolution == null) return (null, null);

    final parts = resolution.split(':');
    if (parts.length != 2) return (null, null);

    return (int.tryParse(parts[0]), int.tryParse(parts[1]));
  }

  Future<
    ({
      int? videoWidth,
      int? videoHeight,
      int? outputWidth,
      int? outputHeight,
      double? sourceFrameRate,
      bool isHdr,
    })
  >
  _targetMedia(String inputPath, String? resolution) async {
    final target = _parseResolution(resolution);
    final (targetWidth, targetHeight) = target;

    try {
      final info = await _compressor.getMediaInfo(inputPath);
      final isHdr = info.isHdr ?? false;
      if (targetWidth == null || targetHeight == null) {
        return (
          videoWidth: null,
          videoHeight: null,
          outputWidth: info.width,
          outputHeight: info.height,
          sourceFrameRate: info.frameRate,
          isHdr: isHdr,
        );
      }
      final (width, height) = targetResolutionForSource(
        targetWidth: targetWidth,
        targetHeight: targetHeight,
        sourceWidth: info.width,
        sourceHeight: info.height,
      );
      return (
        videoWidth: width,
        videoHeight: height,
        outputWidth: width,
        outputHeight: height,
        sourceFrameRate: info.frameRate,
        isHdr: isHdr,
      );
    } catch (_) {
      return (
        videoWidth: targetWidth,
        videoHeight: targetHeight,
        outputWidth: targetWidth,
        outputHeight: targetHeight,
        sourceFrameRate: null,
        isHdr: false,
      );
    }
  }

  static (int, int) targetResolutionForSource({
    required int targetWidth,
    required int targetHeight,
    required int? sourceWidth,
    required int? sourceHeight,
  }) {
    if (sourceWidth == null || sourceHeight == null) {
      return (targetWidth, targetHeight);
    }

    final sourcePortrait = sourceHeight > sourceWidth;
    final targetPortrait = targetHeight > targetWidth;
    final maxWidth = sourcePortrait == targetPortrait
        ? targetWidth
        : targetHeight;
    final maxHeight = sourcePortrait == targetPortrait
        ? targetHeight
        : targetWidth;
    final scale = [
      maxWidth / sourceWidth,
      maxHeight / sourceHeight,
      1.0,
    ].reduce((a, b) => a < b ? a : b);

    return (
      _evenDimension(sourceWidth * scale),
      _evenDimension(sourceHeight * scale),
    );
  }

  static int _evenDimension(double value) {
    final rounded = value.round();
    return rounded.isEven ? rounded : rounded - 1;
  }
}
