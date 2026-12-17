# Platform Integration

## Media Selection

## External Share and iOS Shortcuts

iOS Share and Action extensions and the iOS 16+ `Compress Videos in minimo` App Intent
publish atomic request directories into the App Group
`group.com.khlebobul.minimoVideo`. Files are copied before `manifest.json` is
written and the staging directory is atomically renamed. Runner validates and
copies each request into `Library/Caches/picked_videos`, then removes it.
Both extensions support 1–20 movies and reuse the same import screen. The
Share Extension appears in the share sheet's app row. The Action Extension
adds a separate item in the actions list below it. To use it, select videos
in Photos, tap **Share**, and choose **Compress with minimo**. After import,
open minimo to continue with the queued videos.

Android declares `ACTION_SEND` and `ACTION_SEND_MULTIPLE` for `video/*`,
deduplicates incoming `content://` URIs, and copies them sequentially only when
Flutter consumes the pending request after startup cache cleanup.

The start screen and the compression screen's add-more action show the same source sheet (`from gallery` / `from files`) before opening a native picker. Flutter passes `source` (`gallery` | `files`) to `pickVideos`. Selection from the compression screen is restricted to the pre-compression `ready` state and appends files to the existing batch.

### iOS

- **Gallery:** `PHPickerViewController` filtered to videos with unlimited multi-selection. It keeps the Photos `assetIdentifier`, but marks the source deletable only when the matching `PHAsset` is actually visible to the app.
- **Files:** `UIDocumentPickerViewController` for `UTType.movie`, multi-selection, `asCopy: true`. No Photos identifier — original deletion is unavailable for these picks.

Selected files are imported sequentially into
`Library/Caches/picked_videos` to avoid parallel disk/memory pressure and to
keep native writes aligned with Flutter cache accounting. Generated previews
use `Library/Caches/minimo_thumbnails`. Cold-start and manual cleanup also scan
the native `tmp` directory for files left by older app versions or an
interrupted compressor run. Neither picker path requests broad library
permission. Cache copies use a UUID and a short file extension. This prevents
collisions between imports and keeps long source names out of cache paths.
The original filename remains available for display and output naming.

When copying with progress, iOS reads 1 MiB at a time and releases Foundation's
temporary buffers after each chunk. The importer compares the source and cache
sizes when available, then checks for a video track with AVFoundation. Files
import logs include the extension and native error code. Flutter debug logs
also show import and compression errors. The iOS picker requires a container
AVFoundation can read. Files also accepts MKV with H.264 or HEVC video and AAC audio. The compressor remuxes supported MKV files to MP4 for validation, thumbnails, and compression. The side-by-side player skips MKV originals on iOS.

For private-picker videos outside the app's Limited Photos selection, iOS reads
the embedded QuickTime creation date and ISO 6709 location from the temporary
file representation. This does not expand Photos access. It allows saving a
compressed copy with the available date/GPS metadata, but source albums,
favorite state, and original deletion remain unavailable.

### Android

- **Gallery:** system photo picker (`MediaStore.ACTION_PICK_IMAGES`, `video/*`) on Android 13+; `ACTION_GET_CONTENT` + `video/*` on older versions. Selected URIs are imported only; Android does not retain identifiers for replacement or deletion.
- **Files:** `ACTION_OPEN_DOCUMENT`, `video/*`, multi-selection. Document picks are non-deletable.

Previews come from `LightCompressor.getVideoThumbnail()` first, because `MediaMetadataRetriever` cannot decode iPhone Dolby Vision on most devices while the plugin falls back to the HEVC base layer. Those files live in the plugin's temp directory: session cleanup deletes them by path and manual cache clearing calls `LightCompressor().clearCache()`. If the plugin fails, the native `createThumbnail` fallback writes to `cacheDir/minimo_thumbnails`. Cancelled or failed imports remove their own completed and partial copies after the copy operation finishes. Cache filenames are reserved atomically to avoid collisions with a retry.

Selected URIs are copied sequentially into app cache on a background thread with a 1 MB buffer. After copying, native code verifies that the cached file contains a video track; invalid files are deleted and the pick fails so Flutter shows an error snackbar instead of opening compression. A later add-more pick must not clear `picked_videos`, because the existing batch still references those cached copies; session cleanup removes the tracked copies on exit, with cold-start cleanup as a fallback.

Both platforms report `pickProgress` (`processed`/`total`) over the videos method channel while files are imported. `CompressScreen` displays it in the disabled Compress button while the rest of the settings remain interactive.

Leaving `CompressScreen` during import calls `cancelVideoPick`. Native code
releases the pending method result immediately and identifies each import
session so completion from an abandoned copy cannot clear or complete a later
retry.

## Gallery and Deletion

- Normal saving uses `gal` and may request add-only gallery permission.
- On iOS, beside-original and replace-original use native `saveReplacement`.
  Both preserve supported metadata; only replace requests source deletion after
  the new asset is created and verified.
- Beside-original is available when either Photos metadata or embedded
  QuickTime date/GPS is available. Replace-original requires every successful
  source to resolve to an accessible, deletable `PHAsset`.
- iOS copies the Photos capture date, location, writable user-album membership,
  and favorite state. The new asset always receives a new local identifier.
- iOS original deletion requests Photos read/write authorization only when deletion is confirmed.
- Flutter carries separate `canPreserveMetadata` and `canDeleteOriginal`
  capabilities plus fallback capture date/GPS. UI must not infer either
  capability from identifier presence alone.
- Android always reports picks as non-deletable, does not register native
  replacement/deletion methods, and saves directly through `gal` when the user
  taps save. The beside/replace sheet remains iOS-only.
- Metadata-copy and deletion failures are reported as partial success; a save
  failure leaves the original untouched.

## Native Metadata

| Platform | Duration/thumbnail API |
|---|---|
| iOS | `AVURLAsset`, `AVAssetImageGenerator` |
| Android | `MediaMetadataRetriever`; thumbnails prefer `LightCompressor.getVideoThumbnail()` |

## Screen Awake

`wakelock_plus` keeps the display awake during video import and compression when the setting is enabled.

## Orientation

- Android activity: `screenOrientation="portrait"`
- iPhone: portrait only
- iPad: all orientations with multitasking and dynamic resizing

## iOS Configuration

- Deployment target: 15.0
- Flutter plugins are linked through Swift Package Manager.
- `ITSAppUsesNonExemptEncryption = false`
- Photo library usage strings are defined in `Info.plist`

## Android Configuration

- Min SDK: 24
- Gradle 9.5.0, Android Gradle Plugin 9.3.1, Kotlin Gradle Plugin 2.4.20
- `android.builtInKotlin=false` and `android.newDsl=false` so plugins that still apply `kotlin-android` keep building. `in_app_review` 2.0.12 is the remaining KGP holdout; `shared_preferences_android` 2.5.4 does not apply KGP.
- The wrapper URL is `https://services.gradle.org/distributions/gradle-9.5.0-all.zip` (not `downloads.gradle.org`, and not `gradle-9.5`)
- JitPack repository is required by `light_compressor_v2`
- Hardware acceleration remains enabled

---

[Back to SKILLS.md](../../SKILLS.md)

## Background picker imports

Gallery and Files imports acquire runtime after selection. iOS 26+ reuses the
continued-processing runtime with a separate `.import.*` identifier and CPU-only
resources, system progress, and cancellation. Earlier iOS or denied admission
uses a finite UIKit background task; expiration cancels the import. A granted
continued-processing task releases the finite fallback lease. Android starts a
`dataSync` foreground service with progress, cancellation, and a partial wakelock;
the service ends on completion, failure, cancellation, or system timeout. Copy
loops check cancellation between 1 MB chunks. Existing session IDs protect retries.
Force quit does not resume imports. External Share/Shortcut inbox consumption
retains its existing behavior. Device checks: select large/cloud videos from both
sources, Home/lock, resume, cancel, retry, and inspect cache cleanup on each OS.
