# Localization

## Supported Locales

| Code | Language | Source |
|---|---|---|
| `en` | English | `lib/l10n/intl_en.arb` |
| `ru` | Russian | `lib/l10n/intl_ru.arb` |
| `es` | Spanish | `lib/l10n/intl_es.arb` |
| `pt` | Portuguese (Brazil) | `lib/l10n/intl_pt.arb` |
| `de` | German | `lib/l10n/intl_de.arb` |
| `fr` | French | `lib/l10n/intl_fr.arb` |
| `zh` | Chinese (Simplified) | `lib/l10n/intl_zh.arb` |
| `hi` | Hindi | `lib/l10n/intl_hi.arb` |
| `nl` | Dutch | `lib/l10n/intl_nl.arb` |
| `ko` | Korean | `lib/l10n/intl_ko.arb` |
| `ja` | Japanese | `lib/l10n/intl_ja.arb` |
| `it` | Italian | `lib/l10n/intl_it.arb` |
| `tr` | Turkish | `lib/l10n/intl_tr.arb` |

The default follows the system locale. Users can select any supported language or the system language in Settings.

iOS localizes the share sheet action from the Action Extension bundle. It displays
**Сжать с minimo** in Russian and falls back to **Compress with minimo** for
other system languages. Flutter’s language setting applies to the in-app release
notes, which cover all 13 languages.

## Workflow

1. Add the same key to every ARB file.
2. Declare placeholder metadata in `intl_en.arb` for every `{name}` and plural. Other locales must use the same placeholder names and types.
3. Write plurals as ICU messages: `{count, plural, =1{...} other{...}}`. Add `one`, `few`, and `many` where the language needs them. Do not combine `=1` with `one`: gen-l10n maps both to the same branch and warns that `=1` is overridden. `'` stays a normal character; do not turn on `use-escaping`.
4. Regenerate:

```bash
flutter gen-l10n
```

`flutter: generate: true` also runs this during `flutter pub get` and builds.

5. Run `flutter analyze` and `flutter test`.

Do not edit `lib/l10n/app_localizations.dart` or `lib/l10n/app_localizations_*.dart` by hand. Commit them with the ARB change.

## Usage

UI code reads strings through `S.of(context)`. `l10n.yaml` sets `output-class: S` and `nullable-getter: false`, so `S.of` returns `S`. Supported locales are `S.supportedLocales`, with English first so it remains the fallback. Avoid hardcoded user-visible text in Dart and native platform code where Flutter can own the message.

`MainApp` adds `S.delegate` in front of `GlobalMaterialLocalizations.delegates` from `package:material_ui`. That list also supplies Cupertino and widget-library strings.

---

[Back to SKILLS.md](../../SKILLS.md)
