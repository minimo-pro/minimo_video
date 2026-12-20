import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/compression/domain/compression_settings.dart';

class AppSettingsService extends ChangeNotifier {
  static const _addKompressoPrefixKey = 'add_kompresso_prefix';
  static const _showOverheatWarningKey = 'show_overheat_warning';
  static const _saveVideosToAlbumKey = 'save_videos_to_album';
  static const _preventScreenSleepKey = 'prevent_screen_sleep';
  static const _languageCodeKey = 'language_code';
  static const _compressionQualityKey = 'compression_quality';
  static const _keepMetadataKey = 'keep_metadata';
  static const _darkThemeKey = 'dark_theme';
  static const appPrefix = 'minimo_';
  static const albumName = 'Minimo';

  static final instance = AppSettingsService._();

  AppSettingsService._();

  late SharedPreferences _preferences;
  bool addKompressoPrefix = true;
  bool showOverheatWarning = true;
  bool saveVideosToAlbum = false;
  bool preventScreenSleep = true;
  String? languageCode;
  bool? darkTheme;
  SimpleCompressionQuality compressionQuality = SimpleCompressionQuality.medium;
  bool keepMetadata = false;

  Locale? get locale => languageCode == null ? null : Locale(languageCode!);
  ThemeMode get themeMode => switch (darkTheme) {
    true => ThemeMode.dark,
    false => ThemeMode.light,
    null => ThemeMode.system,
  };

  Future<void> load() async {
    _preferences = await SharedPreferences.getInstance();
    addKompressoPrefix =
        _preferences.getBool(_addKompressoPrefixKey) ?? addKompressoPrefix;
    showOverheatWarning =
        _preferences.getBool(_showOverheatWarningKey) ?? showOverheatWarning;
    saveVideosToAlbum =
        _preferences.getBool(_saveVideosToAlbumKey) ?? saveVideosToAlbum;
    preventScreenSleep =
        _preferences.getBool(_preventScreenSleepKey) ?? preventScreenSleep;
    languageCode = _preferences.getString(_languageCodeKey);
    compressionQuality =
        SimpleCompressionQuality.values.asNameMap()[_preferences.get(
          _compressionQualityKey,
        )] ??
        SimpleCompressionQuality.medium;
    keepMetadata = _preferences.get(_keepMetadataKey) == true;
    darkTheme = _preferences.getBool(_darkThemeKey);
  }

  Future<void> setAddKompressoPrefix(bool value) =>
      _setBool(_addKompressoPrefixKey, value, (v) => addKompressoPrefix = v);

  Future<void> setShowOverheatWarning(bool value) =>
      _setBool(_showOverheatWarningKey, value, (v) => showOverheatWarning = v);

  Future<void> setSaveVideosToAlbum(bool value) =>
      _setBool(_saveVideosToAlbumKey, value, (v) => saveVideosToAlbum = v);

  Future<void> setPreventScreenSleep(bool value) =>
      _setBool(_preventScreenSleepKey, value, (v) => preventScreenSleep = v);

  Future<void> setCompressionQuality(SimpleCompressionQuality quality) async {
    compressionQuality = quality;
    await _preferences.setString(_compressionQualityKey, quality.name);
  }

  Future<void> setKeepMetadata(bool value) async {
    keepMetadata = value;
    await _preferences.setBool(_keepMetadataKey, value);
  }

  Future<void> setDarkTheme(bool value) =>
      _setBool(_darkThemeKey, value, (v) => darkTheme = v);

  Future<void> setLanguageCode(String? value) async {
    languageCode = value;
    if (value == null) {
      await _preferences.remove(_languageCodeKey);
    } else {
      await _preferences.setString(_languageCodeKey, value);
    }
    notifyListeners();
  }

  Future<void> _setBool(
    String key,
    bool value,
    ValueChanged<bool> update,
  ) async {
    update(value);
    await _preferences.setBool(key, value);
    notifyListeners();
  }
}
