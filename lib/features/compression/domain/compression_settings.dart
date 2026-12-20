class CompressionSettings {
  static const bytesPerMb = 1024 * 1024;
  final int? targetBytes;
  final double crf;
  final String? resolution;
  final CompressionAudioMode audioMode;
  final double? videoBitrateMbps;
  final int? frameRate;
  final CompressionCodec codec;

  const CompressionSettings({
    this.targetBytes,
    this.crf = 28,
    this.resolution = '1280:720',
    this.audioMode = CompressionAudioMode.stereo,
    this.videoBitrateMbps,
    this.frameRate,
    this.codec = CompressionCodec.h264,
  });

  factory CompressionSettings.fromQuality(SimpleCompressionQuality quality) =>
      switch (quality) {
        SimpleCompressionQuality.high => const CompressionSettings(
          crf: 22,
          resolution: null,
        ),
        SimpleCompressionQuality.medium => const CompressionSettings(),
        SimpleCompressionQuality.low => const CompressionSettings(
          crf: 34,
          resolution: '854:480',
        ),
      };

  CompressionSettings copyWith({
    Object? targetBytes = _unset,
    double? crf,
    Object? resolution = _unset,
    CompressionAudioMode? audioMode,
    Object? videoBitrateMbps = _unset,
    Object? frameRate = _unset,
    CompressionCodec? codec,
  }) {
    return CompressionSettings(
      targetBytes: targetBytes == _unset
          ? this.targetBytes
          : targetBytes as int?,
      crf: crf ?? this.crf,
      resolution: resolution == _unset
          ? this.resolution
          : resolution as String?,
      audioMode: audioMode ?? this.audioMode,
      videoBitrateMbps: videoBitrateMbps == _unset
          ? this.videoBitrateMbps
          : (videoBitrateMbps as num?)?.toDouble(),
      frameRate: frameRate == _unset ? this.frameRate : frameRate as int?,
      codec: codec ?? this.codec,
    );
  }

  SimpleCompressionQuality get simpleQuality {
    if (crf <= 22 && resolution == null) return SimpleCompressionQuality.high;
    if (crf <= 28 && resolution == '1280:720') {
      return SimpleCompressionQuality.medium;
    }
    return SimpleCompressionQuality.low;
  }

  int? get validatedFrameRate {
    if (frameRate case final value? when value <= 0) {
      throw ArgumentError.value(
        value,
        'frameRate',
        'Must be greater than zero',
      );
    }
    return frameRate;
  }

  double effectiveBitrateMbps({
    int? outputWidth,
    int? outputHeight,
    double? sourceFrameRate,
  }) {
    final configuredFrameRate = validatedFrameRate;
    if (videoBitrateMbps case final bitrate?) {
      if (!bitrate.isFinite || bitrate <= 0) {
        throw ArgumentError.value(
          bitrate,
          'videoBitrateMbps',
          'Must be finite and greater than zero',
        );
      }
      return bitrate;
    }

    final validSourceFrameRate = sourceFrameRate != null && sourceFrameRate > 0
        ? sourceFrameRate
        : null;
    final outputFps = configuredFrameRate == null
        ? validSourceFrameRate ?? 30
        : validSourceFrameRate == null
        ? configuredFrameRate.toDouble()
        : configuredFrameRate.clamp(1, validSourceFrameRate);
    final resolutionParts = resolution?.split(':');
    final width =
        outputWidth ??
        (resolutionParts?.length == 2
            ? int.tryParse(resolutionParts!.first)
            : null);
    final height =
        outputHeight ??
        (resolutionParts?.length == 2
            ? int.tryParse(resolutionParts![1])
            : null);

    double bitrate;
    if (width == null || height == null) {
      bitrate = _presetBitrateMbps(crf) * outputFps / 30;
      if (codec == CompressionCodec.hevc) bitrate *= 0.72;
    } else {
      final bitsPerPixel = codec == CompressionCodec.hevc ? 0.05 : 0.07;
      final qualityScale = crf <= 28 ? 1.0 : 0.75;
      bitrate = width * height * outputFps * bitsPerPixel * qualityScale / 1e6;
    }

    return bitrate.clamp(1.0, 8.0);
  }

  double get resolutionEstimateScale => switch (resolution) {
    null => 1,
    '1920:1080' => 0.925,
    '1280:720' => 0.806,
    '854:480' => 0.624,
    '640:360' => 0.516,
    _ => 0.806,
  };

  static int _presetBitrateMbps(double crf) =>
      crf <= 22 ? 4 : (crf <= 28 ? 2 : 1);
}

const _unset = Object();

enum SimpleCompressionQuality { high, medium, low }

enum CompressionAudioMode { stereo, remove }

enum CompressionCodec { h264, hevc }
