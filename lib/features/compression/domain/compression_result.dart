import 'compression_settings.dart';

sealed class CompressionFailure {}

class InsufficientSpace extends CompressionFailure {
  final String neededMb;
  final String availableMb;

  InsufficientSpace(this.neededMb, this.availableMb);
}

class TargetSizeUnreachable extends CompressionFailure implements Exception {}

class UnsupportedVideo extends CompressionFailure {}

class UnreadableVideo extends CompressionFailure {}

class CompressionResult {
  final CompressionFailure? failure;
  final bool success;
  final int? originalSize;
  final int? outputSize;
  final String? outputPath;
  final int? durationMs;
  final CompressionCodec? usedCodec;
  final bool sourceIsHdr;
  final bool outputIsHdr;

  const CompressionResult({
    required this.success,
    this.failure,
    this.originalSize,
    this.outputSize,
    this.outputPath,
    this.durationMs,
    this.usedCodec,
    this.sourceIsHdr = false,
    this.outputIsHdr = false,
  });
}
