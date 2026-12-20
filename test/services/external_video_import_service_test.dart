import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_video/features/compression/domain/compression_settings.dart';
import 'package:minimo_video/services/app_settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:minimo_video/services/external_video_import_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('minimo_video/external_videos');

  tearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null),
  );

  test('share restores saved quality and shortcuts override it once', () async {
    SharedPreferences.setMockInitialValues({'compression_quality': 'low'});
    await AppSettingsService.instance.load();
    final service = ExternalVideoImportService();
    for (final (preset, expected) in [
      (null, SimpleCompressionQuality.low),
      ('medium', SimpleCompressionQuality.medium),
      (null, SimpleCompressionQuality.low),
    ]) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            channel,
            (_) async => {
              'preset': ?preset,
              'files': [
                {'path': '/shared.mov', 'name': 'shared.mov', 'size': 42},
              ],
            },
          );
      expect((await service.consume())?.settings.simpleQuality, expected);
    }
  });

  test(
    'maps external files and shortcut preset without delete capability',
    () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            channel,
            (_) async => {
              'preset': 'high',
              'files': [
                {'path': '/shared.mov', 'name': 'shared.mov', 'size': 42},
              ],
            },
          );

      final request = await ExternalVideoImportService().consume();

      expect(request?.settings.simpleQuality, SimpleCompressionQuality.high);
      expect(request?.videos.single.path, '/shared.mov');
      expect(request?.videos.single.canDeleteOriginal, isFalse);
      expect(request?.videos.single.canPreserveMetadata, isFalse);
    },
  );
}
