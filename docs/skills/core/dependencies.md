# Dependencies and Maintenance

## Main Packages

| Package | Purpose |
|---|---|
| `light_compressor_v2` | Native video compression, metadata, and progress stream |
| `flutter_bloc` | Compression state orchestration |
| `auto_route` | Typed navigation |
| `shared_preferences` | Settings and onboarding state |
| `gal` | Save videos to gallery |
| `share_plus` | Share output files |
| `video_player` | Local before/after playback on the result screen |
| `in_app_review` | Request or open app review |
| `upgrader` | Prompt when a store update is available. 14.x widgets require `material_ui` |
| `material_ui` | Material widgets, theme, and localizations |
| `cupertino_ui` | Cupertino widgets used by the store-update dialog |
| `pub_semver` | Compare changelog versions |
| `path_provider`, `path` | Temporary file management |
| `intl` | Localization messages and plural selection |
| `package_info_plus` | App version for changelog and about screen |
| `motor` | Press interaction motion |
| `stupid_simple_sheet` | Modal sheets with scroll-to-drag dismissal |
| `flutter_svg` | SVG icons |

`light_compressor_v2 1.15.0` supports fractional Mbps, optional 10-bit HDR export on iOS, and decoding Dolby Vision through its HEVC base layer on Android. The version is pinned in `pubspec.yaml`. Verify codec changes on physical devices.

UI code imports Material from `package:material_ui/material_ui.dart`. `MainApp` passes `GlobalMaterialLocalizations.delegates` and wraps the navigator in `MaterialUiCompatibilityBridge`, so packages that still import `package:flutter/material.dart` can read the theme. Generated localizations import `package:flutter/widgets.dart` and `GlobalMaterialLocalizations` from `package:material_ui`.

Keep `shared_preferences_android` at 2.4.24 or newer so Android does not apply the Kotlin Gradle Plugin. `in_app_review` 2.0.12 still applies KGP; the Built-in Kotlin fix is only in unpublished PR https://github.com/britannio/in_app_review/pull/180. Do not switch that plugin to a git dependency. Re-check pub.dev for 2.0.13 before enabling `android.builtInKotlin=true`.

## Commands

```bash
flutter pub get
dart run build_runner build
flutter gen-l10n
flutter analyze
flutter test
flutter build apk --debug
flutter build ios --debug --no-codesign
```

Use `dart run build_runner build` after route changes. Use `flutter gen-l10n` after ARB changes.
The iOS project uses Flutter's Swift Package Manager integration. Do not add CocoaPods back unless a dependency has no SPM path.

## Platform Requirements

- Dart: `^3.12.0`
- Android min SDK: 24
- Android build: JDK 21, Gradle 9.5.0, AGP 9.3.1, Kotlin 2.4.20. AGP 9.3 lint calls `List.removeLast()`, so a JDK 19 `flutter config --jdk-dir` crashes release builds. Use Android Studio’s bundled JBR or another JDK 21.
- iOS deployment target: 15.0

---

[Back to SKILLS.md](../../SKILLS.md)
