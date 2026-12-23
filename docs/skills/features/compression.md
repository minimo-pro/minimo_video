# Video Compression

## File size limits

The per-video limit and displayed file sizes use decimal units (1 MB = 1,000,000 bytes). At 20 MB, files up to and including 20,000,000 bytes are skipped. A 20,500,000-byte file needs compression. The adapter checks the output against the exact byte limit.

## Presets

| Outcome | Internal CRF tier | Target bitrate | Resolution |
|---|---:|---:|---|
| Quality | 22 | 4 Mbps | original |
| Balanced | 28 | 2 Mbps | 1280×720 |
| Smaller | 34 | 1 Mbps | 854×480 |

Preset bitrates are nominal for 30 FPS H.264 input. CRF is retained internally to map existing UI state to `light_compressor_v2`; users do not edit it directly.

The simple UI also states that processing happens on-device and is open source,
and that the original stays when the output saves less than 10%.

Advanced mode allows:

- Original, 1080p, 720p, 480p, or 360p resolution
- Automatic or 1–20 Mbps video bitrate in 0.5 Mbps steps (e.g. 1.5 Mbps), selected with
  a hand-drawn horizontal slider with an outlined diamond thumb, selection haptics,
  and a quick return to automatic
- Original, 60, 30, 24, or 15 FPS output; the package only downsamples
- H.264 or HEVC output; unsupported HEVC hardware falls back to H.264
- Stereo audio or no audio

With automatic bitrate, `CompressionSettings.effectiveBitrateMbps()` derives the encoder target from the fitted output pixel count, effective output FPS, quality tier, and codec efficiency. Original resolution uses source dimensions for bitrate calculation without passing them as resize dimensions. Requested FPS is capped at the source FPS because the package only downsamples. HEVC targets fewer bits than H.264 for comparable quality. `light_compressor_v2` accepts fractional Mbps. Automatic targets retain their fractional precision and are clamped to `1–8 Mbps`. Manually selected values use `0.5 Mbps` steps up to `20 Mbps` and are absolute, not modified by resolution, FPS, or codec. `CompressionSettings.videoBitrateMbps` and the shared encode plan use `double`; `null` means automatic. Both native compression and native size estimates receive the same unrounded value. Manual bitrate must be finite and greater than zero.

`light_compressor_v2 1.15.0` does not expose encoder speed presets or video
container metadata copying. Do not add UI switches for either until the native
pipeline can honor them on both Android and iOS.

Reduced-resolution presets preserve the source orientation. Before passing a
custom `videoWidth`/`videoHeight` to `light_compressor_v2`,
`VideoCompressorAdapter` reads `LightCompressor.getMediaInfo()` and fits the
target inside the raw encoded `width`/`height` while preserving the source
aspect ratio. The plugin applies rotation metadata itself, so passing display
dimensions would rotate the target twice. Original resolution does not pass
custom dimensions and relies on the package's `keepOriginalResolution` path.

Retained audio is encoded as AAC at 128 kbps. Do not switch back to passthrough: `light_compressor_v2 1.8.1` can crash inside `AVAssetWriter.addInput` when the source audio format is incompatible with MP4. Since 1.11.0 the package also re-encodes non-AAC audio (for example camera PCM in `.mov`) on iOS; Android cannot read QuickTime PCM and drops that track.

On iOS, compression requests `HdrMode.keep` for [#58](https://github.com/minimo-pro/minimo_video/issues/58). The package writes HDR as HEVC Main10 even if H.264 was selected. It preserves HLG or PQ, carries over HDR10 metadata when available, and can regenerate Dolby Vision 8.4 metadata for iPhone recordings. Without support for Main10 encoding, iOS tone-maps to BT.709 SDR. Android writes SDR and tone-maps on Android 13+ when the decoder supports it.

`MediaInfo.isHdr` identifies HDR sources for the selection badge and the platform-specific settings hint. The comparison uses the native result's `isHdr` to show `HDR` when the output retained it, or `HDR → SDR` for a converted HDR source.

## Pipeline

1. Native picker copies selected videos to app cache.
2. `VideoCompressorAdapter` maps settings to `light_compressor_v2`.
3. Plugin compresses with native Android/iOS codecs.
4. Progress stream is normalized from `0–100` to `0–1`.
5. Output is moved to app temporary storage only when it saves at least 10%.
6. Smaller savings are treated as already optimized: output is deleted, original remains.

The plugin-reported `usedFormat` is stored with each successful result. If
HEVC was requested but hardware fallback produced H.264, the result screen
shows a localized notice.

`BackgroundConfig` keeps compression running through an Android foreground service when the app is minimized or the screen is off.

On iOS 26+, `BackgroundCompressionService` requests a native `BGContinuedProcessingTask` for the entire sequential batch before encoding starts. Runner registers each concrete task identifier before submission (the wildcard is only in `Info.plist`), requests background GPU access only when the device supports it, reports weighted progress and file count through the system Live Activity, and completes the task after output files are finalized. System cancellation/expiration uses the normal cancellation flow. The task only starts if immediate admission succeeds; otherwise compression retains the foreground-only fallback. Devices without background GPU support submit a request with default CPU resources for the normal AVAssetReader/Writer pipeline; HDR conversion still requires physical-device validation. Native task tokens reject stale callbacks and progress. No compressor package changes are required.

On older iOS versions, unsupported devices, or denied task admission, the compression screen warns the user to keep the app open. Backgrounding cancels the active native job; returning restarts only the current video and keeps completed batch items. The warning is hidden only after a background runtime grant is received. Force-quitting does not resume work: cold-start cache cleanup remains unchanged. Physical-device validation is required for AVFoundation encoding, HDR conversion, locking, and system cancellation.

## Importing and Adding Videos During Configuration

External imports reuse `CompressRoute(initialVideos, initialSettings)`. iOS
Shortcuts override the saved preset for that session. Platform Share Sheets
use the saved preset, defaulting to Medium. Shared sources never allow original replacement or deletion.

After the start-screen source choice, `CompressScreen` opens the native picker and owns the import. Until native selection is confirmed, it shows the intermediate `VideoLoadingView` instead of an empty settings placeholder; empty `(0, 0)` progress does not reveal settings. Cancellation or a failed empty initial import returns to the start screen. Once `pickProgress(0, total)` confirms a non-empty selection, simple and advanced settings appear and remain interactive while cloud-backed videos download or files copy into cache. Until the first import completes, the preview area shows `MinimoLoader` plus the cloud/large-file hint; zero-byte estimates and the no-savings message stay hidden. After import, each pending thumbnail keeps a compact `MinimoLoader` until its video frame is ready. The Compress button shows its own compact `MinimoLoader` plus picker batch progress and stays disabled until every selected video is ready. Add-more is disabled during import. Top and system back remain available through a confirmation dialog; accepting returns to the start screen while late picker results are ignored. An add-more error restores the actions and shows a localized snackbar.

The plus action beside the bottom Compress button is available only in `CompressStatus.ready`. It uses the same gallery/files source sheet and `VideoFileAdapter.pickVideos` path. Add-more imports use the same non-blocking settings UI and progress state. While files are importing, `CompressScreen` enables the same `prevent_screen_sleep` wakelock used during compression so iCloud downloads and large copies are not interrupted by the display sleeping.

Picked videos are appended through `CompressVideosAdded`; existing compression settings remain unchanged. Videos already in the batch are ignored: provider `sourceIdentifier` is the primary identity, with original filename plus file size as the fallback for providers that do not expose an identifier. The same filtering also removes duplicates returned in one additional pick.

The Bloc keeps `videos`, `thumbnailPaths`, and `videoStatuses` aligned, requests thumbnails for the first three items, invalidates any stale asynchronous estimate, and computes a new estimate for the expanded batch. Empty, cancelled, or duplicate-only picker results leave the batch unchanged. Adding files is not available during processing or on the result screen.

## Estimates

`VideoCompressorAdapter` calls `LightCompressor.getCompressionEstimate()` with
the same quality, codec, dimensions, bitrate, and audio-removal settings used
for compression. Frame rate affects automatic bitrate before that call.
The app consumes the byte estimate only. Each estimate is
capped at original file size. Superseded native estimates stop between videos
so a stale large batch cannot block the latest settings request. Before the
first native estimate arrives, the UI keeps the original size visible with a
loader instead of showing an optimistic local estimate that may jump back up.
Later refreshes keep the previous native estimate visible. Adding videos clears
the old native estimate because it belongs to a different batch. HDR flags from
earlier videos in the session stay until the next estimate merge. A genuine
completed `0%` estimate disables compression, while the adapter's 10%
acceptance threshold remains authoritative for completed output.

## Batch and Progress

- Files run sequentially.
- Overall progress is weighted by original file sizes.
- `currentVideoProgress` drives the percentage beside the active filename.
- Per-video statuses: waiting, processing, compressed, skipped, failed.

## Cancellation

Cancellation increments a generation counter, calls the plugin cancellation API, clears partial results, and returns the Bloc to `ready`. Stale progress events are ignored by compression run ID. Cancellation removes completed and late outputs; the adapter waits for the native job to finish and cleans leftover iOS partial output. Imported videos and thumbnails remain available for retry.

## Output Naming

- Optional prefix: `minimo_`
- Existing prefix is not duplicated
- Invalid filename characters become `_`
- Duplicate outputs receive `_2`, `_3`, and so on
- Output container is MP4

---

[Back to SKILLS.md](../../SKILLS.md)
