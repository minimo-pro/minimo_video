class Utils {
  static const _bytesPerKb = 1000;
  static const bytesPerMb = 1000 * _bytesPerKb;
  static const _bytesPerGb = 1000 * bytesPerMb;

  static String formatSize(int bytes) {
    if (bytes < _bytesPerKb) return '$bytes B';
    if (bytes < bytesPerMb) {
      return '${(bytes / _bytesPerKb).toStringAsFixed(1)} KB';
    }
    if (bytes < _bytesPerGb) {
      return '${(bytes / bytesPerMb).toStringAsFixed(1)} MB';
    }
    return '${(bytes / _bytesPerGb).toStringAsFixed(1)} GB';
  }

  static String savingsPercent(int original, int compressed) {
    return ((1 - compressed / original) * 100).toStringAsFixed(1);
  }
}
