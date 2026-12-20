# Settings and Local Storage

Settings use `shared_preferences` through `AppSettingsService`.

| Key | Type | Default | Purpose |
|---|---|---:|---|
| `add_kompresso_prefix` | `bool` | `true` | Prefix output filenames with `minimo_` |
| `show_overheat_warning` | `bool` | `true` | Show thermal warning during compression |
| `save_videos_to_album` | `bool` | `false` | Save into gallery album `Minimo` |
| `compression_quality` | `String` | `medium` | Last simple preset selected in the app |
| `keep_metadata` | `bool` | `false` | Preselect Save beside original when metadata is available on iOS |
| `prevent_screen_sleep` | `bool` | `true` | Keep the screen awake during video import and compression |
| `language_code` | `String?` | system | Override locale with a supported language code |
| `dark_theme` | `bool?` | system | Override system theme after user selection |
| `onboarding_completed` | `bool` | `false` | Skip onboarding after completion |
| `stats_compressed_videos` | `int` | `0` | Successfully compressed video count |
| `stats_saved_bytes` | `int` | `0` | Total bytes removed by successful compression |

Compression statistics stay on-device in `shared_preferences` and accumulate
from version 1.0.8 onward. Skipped and failed results are not counted.

## Cache

`AppCacheService` manages three temporary directories:

- `picked_videos` — picker copies
- `minimo_video` — compressed outputs waiting for save/share
- `minimo_thumbnails` — generated video previews

On iOS these directories live under `Library/Caches`. The service also measures
and clears the native `tmp` directory so legacy picker copies and partial
compressor outputs are included. The settings screen clears all managed
directories and the compressor plugin cache. `main()` performs the same full
cleanup on every cold start because compression sessions are not restored after
relaunch. Leaving a compression session removes only that session’s imported
copies, outputs, and thumbnails, after active estimate, thumbnail, compression,
save, and share operations finish. Unsaved results require the existing exit
confirmation. Cancellation removes outputs but keeps imported sources and
thumbnails for retry. Files outside managed cache directories are never removed
by session cleanup; failed removals are retried by full cache cleanup.

## Compression Settings

Selecting a preset saves its name. New sessions restore the corresponding
quality and resolution. Manual overrides and target size stay session-only.

The iOS save sheet remembers taps on Save as new and Save beside original.
Replace original always requires an explicit selection and leaves the saved
preference unchanged. When metadata is unavailable the sheet opens on Save
as new without clearing the preference.

---

[Back to SKILLS.md](../../SKILLS.md)
