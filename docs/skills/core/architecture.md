# Architecture

## Structure

```text
lib/
├── main.dart
├── router/                 # auto_route configuration and generated routes
├── screens/                # splash, onboarding, start, settings, info
├── features/compression/
│   ├── bloc/               # events, state, orchestration
│   ├── data/               # compressor and platform file adapters
│   ├── domain/             # settings, picked video, result models
│   └── presentation/       # compression screen and widgets
├── services/               # settings, cache, thermal state, first launch
├── theme/                  # light/dark colors and ThemeData
├── widgets/                # shared controls
├── l10n/                   # source ARB files
└── generated/              # generated localization code
```

Native integration lives in:

- `ios/Runner/SceneDelegate.swift`
- `android/app/src/main/kotlin/com/example/minimo_video/MainActivity.kt`

## Compression State Flow

```text
CompressScreen
  → CompressBloc
    → VideoCompressorAdapter
      → light_compressor_v2
        → native Android/iOS codecs
```

`CompressBloc` owns the selected batch, settings, estimates, HDR flags, status per video, compression progress, cancellation, results, saving, and deletion. `CompressScreen` owns import progress so Bloc settings can change while native picking/copying is still pending, and it holds the screen awake for that import when `prevent_screen_sleep` is enabled. `CompressBloc` holds the same wakelock during compression. `CompressVideosAdded` appends completed imports only while the Bloc is `ready`, extends the aligned thumbnail/status lists, and schedules fresh thumbnails and an estimate without resetting settings. `CompressResultsSaved` receives selected source identifiers from the save sheet and deletes them only after all outputs save. Videos are compressed sequentially. Overall progress is weighted by input file size.

## Platform Channel

Channel: `minimo_video/videos`

| Method | Purpose |
|---|---|
| `pickVideos` | Open gallery or files picker (`source`) and copy selected videos to cache |
| `cancelVideoPick` | Release an active picker/import when leaving the compression screen |
| `deleteOriginals` | Request explicit system deletion of source assets |
| `videoInfo` | Read duration for size estimates |
| `createThumbnail` | Generate cached JPEG preview (iOS; Android fallback after `LightCompressor.getVideoThumbnail()`) |

Channel `minimo_video/external_videos` exposes `consumeExternalVideos` and the
`externalVideosAvailable` callback. `StartPage` alone consumes this queue, so
onboarding, active compression, and unsaved results are never interrupted.

Channel `minimo_video/thermal` exposes `currentState` for overheating warnings.

Channel `minimo_video/device_info` exposes `getInfo` with `osName`, `osVersion`,
and `model` for feedback email diagnostics. iOS returns the hardware identifier
from `uname` (for example `iPhone18,4`); Android returns `Build.MODEL`.

## File Lifecycle

1. The start screen chooses a source and routes immediately to `CompressScreen`, which opens the native picker. Add-more uses the same picker from `ready`.
2. Picker copies selected files into temporary `picked_videos` storage while settings remain interactive and the Compress button reports import progress. Completed picks are appended to the current batch.
3. Compressor writes MP4 output into temporary `minimo_video` storage.
4. Output saving uses `gal`; sharing uses `share_plus`.
5. Outputs saving less than 10% are deleted and marked skipped.
6. Leaving the compression screen removes the session’s tracked cache files once active file operations finish. Unsaved results require exit confirmation; saved results remain previewable/shareable while the screen is open.
7. Cancellation removes completed and late outputs while keeping imported sources for retry. The compressor waits for native cancellation and removes leftover iOS partial MP4 files.
8. App and compressor temporary files are also cleared on every cold start.

## Generated Files

Do not edit these manually:

- `lib/router/app_router.gr.dart`
- `lib/generated/l10n.dart`
- `lib/generated/intl/*`

---

[Back to SKILLS.md](../../SKILLS.md)
