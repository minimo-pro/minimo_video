import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_video/services/changelog_service.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

PackageInfo _packageInfo(String version) => PackageInfo(
  appName: 'minimo',
  packageName: 'com.khlebobul.minimo_video',
  version: version,
  buildNumber: '1',
);

void main() {
  for (final (previous, current) in [
    ('1.4.1', '1.4.2'),
    ('1.4.0', '1.4.1'),
    ('1.3.5', '1.3.6'),
    ('1.3.4', '1.3.5'),
  ]) {
    test('bundled $current notes cover every language', () {
      final translations = <String>{};
      for (final language in Language.values) {
        final changes = unseenChanges(
          lastSeen: previous,
          current: current,
          language: language,
        );
        expect(changes, hasLength(1));
        expect(changes.single, isNotEmpty);
        translations.add(changes.single);
      }
      expect(translations, hasLength(Language.values.length));
    });
  }

  for (final (previous, current) in [
    ('1.3.7', '1.4.0'),
    ('1.3.6', '1.3.7'),
    ('1.3.3', '1.3.4'),
    ('1.3.2', '1.3.3'),
  ]) {
    test('bundled $current notes cover every language', () {
      final translations = <String>{};
      for (final language in Language.values) {
        final changes = unseenChanges(
          lastSeen: previous,
          current: current,
          language: language,
        );
        expect(changes, hasLength(current == '1.4.0' ? 3 : 2));
        if (current == '1.4.0') {
          expect(changes.last, contains('@OpenDeernet'));
          expect(changes.last, isNot(contains('iOS')));
        }
        expect(changes.every((change) => change.isNotEmpty), isTrue);
        translations.add(changes.join('\n'));
      }
      expect(translations, hasLength(Language.values.length));
    });
  }

  test('bundled 1.3.7 notes are platform-neutral in every language', () {
    for (final language in Language.values) {
      final changes = unseenChanges(
        lastSeen: '1.3.6',
        current: '1.3.7',
        language: language,
      );
      expect(changes, hasLength(2));
      expect(
        changes.join(' '),
        isNot(matches(RegExp(r'Android|iOS|iPhone', caseSensitive: false))),
      );
    }
  });

  test('bundled 1.2.0 import and onboarding notes cover every language', () {
    final translations = <String>{};
    for (final language in Language.values) {
      final changes = unseenChanges(
        lastSeen: '1.1.1',
        current: '1.2.0',
        language: language,
      );
      expect(changes, hasLength(2));
      expect(changes.every((change) => change.isNotEmpty), isTrue);

      translations.add(changes.join('\n'));
    }
    expect(translations, hasLength(Language.values.length));
  });

  test('bundled 1.1.1 statistics sharing notes cover every language', () {
    final translations = <String>{};
    for (final language in Language.values) {
      final changes = unseenChanges(
        lastSeen: '1.1.0',
        current: '1.1.1',
        language: language,
      );
      expect(changes, hasLength(1));
      expect(changes.single, isNotEmpty);
      translations.add(changes.single);
    }
    expect(translations, hasLength(Language.values.length));
  });

  test('bundled 1.1.0 background compression notes cover every language', () {
    final translations = <String>{};
    for (final language in Language.values) {
      final changes = unseenChanges(
        lastSeen: '1.0.16',
        current: '1.1.0',
        language: language,
      );
      expect(changes, hasLength(1));
      expect(changes.single, isNotEmpty);
      translations.add(changes.single);
    }
    expect(translations, hasLength(Language.values.length));
  });

  test('upgrade from 1.0.15 to 1.1.0 shows three unique notes', () async {
    for (final language in Language.values) {
      SharedPreferences.setMockInitialValues({
        'onboarding_completed': true,
        'last_seen_version': '1.0.15',
      });
      final service = ChangelogService(
        packageInfo: () async => _packageInfo('1.1.0'),
      );
      final update = await service.initialize(language: language);
      final expected = unseenChanges(
        lastSeen: '1.0.15',
        current: '1.1.0',
        language: language,
      );
      expect(update, isNotNull);
      expect(update!.changes, expected);
      expect(update.changes, hasLength(3));
      expect(update.changes.toSet(), hasLength(3));
    }
  });

  test('bundled 1.0.16 notes are platform-neutral in every language', () {
    for (final language in Language.values) {
      final changes = unseenChanges(
        lastSeen: '1.0.15',
        current: '1.0.16',
        language: language,
      );
      expect(changes, hasLength(2));
      expect(changes.every((change) => change.isNotEmpty), isTrue);
      expect(
        changes.join(' '),
        isNot(matches(RegExp(r'Android|iOS|iPhone', caseSensitive: false))),
      );
    }
  });

  test('bundled 1.0.15 notes are platform-neutral in every language', () {
    for (final language in Language.values) {
      final changes = unseenChanges(
        lastSeen: '1.0.14',
        current: '1.0.15',
        language: language,
      );
      expect(changes, hasLength(3));
      expect(changes.every((change) => change.isNotEmpty), isTrue);
      expect(
        changes.join(' '),
        isNot(matches(RegExp(r'Android|iOS|iPhone|AAC', caseSensitive: false))),
      );
    }
  });

  test(
    'bundled 1.0.13 overlay and fractional bitrate notes cover every language',
    () {
      final changes = {
        for (final language in Language.values)
          unseenChanges(
            lastSeen: '1.0.12',
            current: '1.0.13',
            language: language,
          ).join('\n'),
      };
      expect(changes, hasLength(Language.values.length));
      expect(changes.every((change) => change.isNotEmpty), isTrue);
      for (final language in Language.values) {
        expect(
          unseenChanges(
            lastSeen: '1.0.12',
            current: '1.0.13',
            language: language,
          ),
          hasLength(2),
        );
      }
    },
  );

  test('bundled 1.0.12 cache cleanup notes cover every language', () {
    final changes = {
      for (final language in Language.values)
        unseenChanges(
          lastSeen: '1.0.11',
          current: '1.0.12',
          language: language,
        ).single,
    };
    expect(changes, hasLength(Language.values.length));
    expect(changes.every((change) => change.isNotEmpty), isTrue);
  });

  test('bundled 1.0.11 slider changelog is localized for every language', () {
    final changes = {
      for (final language in Language.values)
        unseenChanges(
          lastSeen: '1.0.10',
          current: '1.0.11',
          language: language,
        ).single,
    };

    expect(changes, hasLength(Language.values.length));
    expect(changes.every((change) => change.isNotEmpty), isTrue);
    expect(
      unseenChanges(
        lastSeen: '1.0.10',
        current: '1.0.11',
        language: Language.en,
      ).single,
      contains('1–20 mbps'),
    );
  });

  test('bundled 1.0.8 changelog is localized for every language', () {
    final changes = {
      for (final language in Language.values)
        unseenChanges(lastSeen: '1.0.7', current: '1.0.8', language: language),
    };

    expect(changes, hasLength(Language.values.length));
    expect(changes.every((change) => change.isNotEmpty), isTrue);
    expect(changes.every((change) => change.length == 2), isTrue);
  });

  test('every language code resolves to its language', () {
    for (final language in Language.values) {
      expect(Language.fromCode(language.code), language);
    }
  });

  test(
    'currentUpdate returns current release after it was already seen',
    () async {
      SharedPreferences.setMockInitialValues({'last_seen_version': '1.0.6'});
      final service = ChangelogService(
        packageInfo: () async => _packageInfo('1.0.6'),
      );

      final update = await service.currentUpdate(language: Language.ru);

      expect(update?.version, '1.0.6');
      expect(
        update?.changes,
        unseenChanges(
          lastSeen: '1.0.5',
          current: '1.0.6',
          language: Language.ru,
        ),
      );
    },
  );

  test('bundled 1.0.2 changelog is shown after 1.0.1', () {
    expect(
      unseenChanges(lastSeen: '1.0.1', current: '1.0.2', language: Language.en),
      hasLength(4),
    );
  });

  test('unseenChanges returns every version between last seen and current', () {
    final changes = unseenChanges(
      lastSeen: '1.2.0',
      current: '1.5.0',
      language: Language.en,
      changelog: const {
        '1.2.0': {
          Language.en: ['old'],
        },
        '1.3.0': {
          Language.en: ['middle'],
        },
        '1.5.0': {
          Language.en: ['latest'],
        },
      },
    );

    expect(changes, ['middle', 'latest']);
  });

  test('unseenChanges treats malformed lastSeen as never seen', () {
    final changes = unseenChanges(
      lastSeen: 'not-a-version',
      current: '1.5.0',
      language: Language.en,
      changelog: const {
        '1.3.0': {
          Language.en: ['middle'],
        },
        '1.5.0': {
          Language.en: ['latest'],
        },
      },
    );

    expect(changes, ['middle', 'latest']);
  });

  test('initialize discards corrupt last_seen_version and continues', () async {
    SharedPreferences.setMockInitialValues({
      'onboarding_completed': true,
      'last_seen_version': 'corrupt',
    });
    final service = ChangelogService(
      packageInfo: () async => _packageInfo('1.0.1'),
    );

    final update = await service.initialize(language: Language.en);

    expect(update?.changes, isNotEmpty);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('last_seen_version'), isNull);
  });

  test('initialize skips first install and saves current version', () async {
    SharedPreferences.setMockInitialValues({'onboarding_completed': false});
    final service = ChangelogService(
      packageInfo: () async => _packageInfo('1.0.0'),
    );

    expect(await service.initialize(language: Language.en), isNull);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('last_seen_version'), '1.0.0');
  });
}
