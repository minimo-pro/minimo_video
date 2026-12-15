# Results, Saving, and Errors

## Result Semantics

| Condition | Status | Output |
|---|---|---|
| Output saves at least 10% | `compressed` | Temporary MP4 retained |
| Output saves less than 10% | `skipped` | New MP4 deleted |
| Plugin/IO operation throws | `failed` | Error stored in Bloc state |
| User cancels | returns to `ready` | Partial run results cleared |

Mixed batches can contain compressed, skipped, and failed items. Save/share actions use successful output paths only. Saved-space totals exclude skipped and failed videos.

## Preview

Successful results can be previewed from `CompressionResultView`. The preview uses `video_player` to show original and compressed local files as aligned full-frame overlays. A draggable vertical divider reveals the compressed video on the right; both layers retain the same centered, contained viewport while the divider moves. The viewport follows the original aspect ratio, including portrait video. Tap or drag horizontally to move the divider, or use accessibility increase/decrease actions. Both videos share play/pause and seek controls and remain muted.

Only `state.successResults` are previewable. Skipped and failed items stay in the status list.

## Share

`CompressionResultView` places `VS`, save, and icon-only share in the bottom row. `VS` opens comparison immediately. Share passes all successful MP4 paths to `share_plus`. On tablets, `sharePositionOrigin` comes from result-view bounds. Failures are shown through an error snackbar.

## Save

On iOS, filled primary save opens a sheet with three explicit modes: save as new,
save beside the original, or replace the original. Save as new uses `gal`.
Beside and replace use the native create-and-verify path with source metadata;
replace then requests original deletion. On Android, the button saves as new
immediately without opening the sheet. If album saving is enabled, album name is
`Minimo`.

An iOS video chosen through the private picker can preserve its embedded
QuickTime capture date and GPS even when it is outside the app's Limited Photos
selection. Beside-original remains available for that case. Replace-original is
disabled because Photos does not expose the original asset for verified
deletion; inaccessible album membership and favorite state cannot be copied.

Saving is guarded by `state.isSaving` against concurrent actions. Successfully
saved outputs, replacements, and deletions are remembered for the current Bloc
run, so partial-failure retries skip completed work or an already deleted Photos
asset. After every output is saved, the primary action shows `Saved` with a
checkmark but remains available; choosing save as new again creates another copy.
Save failure restores the ready action. Exit is blocked while saving. Outputs
remain available for preview, sharing, and repeated saving until the session is
closed; cleanup waits for the share operation to finish. Confirmed exit with
unsaved results discards the session’s temporary files without touching gallery
assets.

## Save and Delete Originals

The save sheet is the only deletion path. For selected originals, the app first
creates and verifies a new gallery asset carrying supported source metadata.
Only after every output is saved does it request deletion using unique non-null
`sourceIdentifier` values whose source is marked deletable. This preserves the
chronological gallery position without risky in-place writes.

- Save success remains valid if original deletion fails.
- Metadata transfer failures use `metadataError` and are reported as partial success.
- Deletion failures use `deleteError`, separate from `saveError`.
- Sources without a platform identifier cannot be deleted.
- Beside is disabled when no source has preservable metadata.
- Replace is enabled only when every successful source is accessible and
  deletable through Photos.
- Output paths equal to source paths are excluded defensively.
- System confirmation remains authoritative; cancellation is not deletion success.

## Compression Errors

- Picker errors, including providers returning non-video files, show an error snackbar and do not add files to the batch.
- User-facing save, delete, and share errors are localized messages; raw platform exceptions remain internal.
- Plugin failure/cancel variants become `StateError` in the adapter.
- The result screen shows localized storage requirements, unsupported format or read errors per video. Unknown errors use a generic message.
- Normal encoder errors mark that item failed; remaining batch items continue.
- User cancellation exits the active run and ignores later callbacks.
- Run IDs reject progress from previous compression runs.
- Thumbnail and estimate failures return `null`; UI falls back instead of blocking compression.

## Known Limitations

- `light_compressor_v2` is pinned to `1.15.0`; update it deliberately and repeat physical-device codec checks.
- Installing/changing a native plugin requires a full rebuild; hot reload cannot register new platform channels.
- Already compressed inputs are re-encoded before the 10% policy decides whether to keep output.
- Estimates are bitrate-based approximations, not guarantees.
- Codec output and compression ratio can differ between Android and iOS.
- Original deletion depends on picker/provider identifiers and is iOS-only.
- Android save is always save-as-new and skips the options sheet because protected
  Photo Picker items do not reliably expose replacement/deletion metadata.
- Gallery ordering in system-specific "Recently Added" views cannot be preserved.
- Flutter tests cannot validate real native video frames or audio synchronization.

---

[Back to SKILLS.md](../../SKILLS.md)
