# Screens and Navigation

Routes use `auto_route` with fade transitions.

| Route | Responsibility |
|---|---|
| `SplashRoute` | Resolve first-launch destination |
| `OnboardingRoute` | Explain local selection, quality, and privacy |
| `StartRoute` | Choose gallery or files, select one or more videos, show store update and changelog prompts |
| `CompressRoute` | Add more videos, configure, run, cancel, save, share, or delete originals |
| `SettingsRoute` | Filename prefix, thermal warning, save/delete defaults, album, cache, language |
| `InfoRoute` | App/version information, rating, sharing, and external links |

Onboarding uses three illustrated steps: selecting a batch, choosing quality, and
saving a private local copy. Video cards fan out, shrink, and gain a save badge.
Cards, badges, step numbers, headings, and descriptions fade and rise in sequence,
following swipe progress; there is no decorative halo, radial marks, or lock badge.
Three thin progress segments fill with swipe position and retain completed steps;
they replace the expanding dots. Next and Get started place their icons after the label. Entry animations have no
continuous loop. Reduced motion keeps illustrations static
and makes Next switch pages immediately. The primary action stays below the
scrollable content, including on small screens with enlarged text. Skip and the
last action both save onboarding completion and the current changelog version
before replacing the route with `StartRoute`.

The About screen links to the project website, email, GitHub, X, and Threads as
full-width text buttons. It has no What's New button; update notes appear through
the start-screen changelog prompt. Threads announces `threads · @khlebobul` and opens
`https://www.threads.com/@khlebobul` with the external URL launcher.
Both email and bug-report actions open a draft with blank space for the user's
message, a separator, then Application Name, iOS/Android version, Device Model,
App Version, and App Build. Values come from the installed app and device;
unavailable device diagnostics use `unknown` without blocking the draft.

After two successful video conversions, the result screen can request a rating.
After three successful conversions, it can suggest minimo (photo) using the app
card from Settings and About. The rating and photo prompts keep their own
conversion counters and three-month cooldowns.
After seven successful compression runs, the app can show a one-time invitation
to star the video repository on GitHub. The GitHub invitation waits for an
eligible run if the rating or photo prompt takes that slot. Both banners slide
in at the top, can be closed, and disappear after ten seconds or when leaving
the compression screen. Reduced motion skips the entry animation.

The start-screen bottom menu also opens a local statistics sheet showing the
number of successfully compressed videos and total space saved. Its counters
roll from zero on open and stay static when reduced motion is enabled.
The statistics sheet sizes itself to its content. Its full-width accent share
button has 20-pixel side margins and 24 pixels plus the system safe area below it. Sharing opens the system share sheet with localized text containing
the stored video count, saved space, and a call to try minimo linking to the
project website.

Settings, info, comparison, and save sheets use fixed-height `showAppSheet` routes via `stupid_simple_sheet`. Compact menus — video source pick, statistics, and changelog — use content-sized `showAppContentSheet` so Android does not stretch a short action list to a tall fraction of the screen. `showVideoPickSourceSheet` reuses the active source sheet for repeated requests on the same Navigator so rapid taps cannot stack duplicate routes. It returns the selected source only after the sheet's reverse transition completes, preventing the loading route from overlapping the closing sheet. Both helpers show the shared top drag handle by default. Swiping down at the top of a nested list dismisses the sheet; while the list can scroll, the same gesture scrolls it. Do not wrap sheet content in a custom `ScrollConfiguration` — the package needs Flutter's default scroll behavior for the scroll-to-drag handoff.

## Compression Screen Modes

The screen renders from `CompressStatus`:

- `ready` → simple/advanced settings and a bottom action row with add-more and compress
- `processing` → size estimate, overall progress, current-file percentage, status list, hold-to-cancel
- `done` → results, saved space, and compact post-compression actions

Before the initial picker confirms a non-empty selection, `CompressScreen` shows `VideoLoadingView` rather than empty video/settings placeholders. Empty `(0, 0)` picker progress keeps this loading view visible, so cancellation returns to `StartRoute` without flashing empty settings. The settings UI appears once progress reports a positive total and stays interactive for the remaining import.

### Navigation chrome

`CompressScreen` owns the top-left icon-only back button for `ready`, initial loading, and `done`. It matches the outlined `47×47` add-video action. Navigation chrome is hidden during `processing`. During import, top and system back show a confirmation dialog before returning to `StartRoute`.

In `ready`, scrolling the main size row out of view pins a compact size summary beside the back button. The summary matches the button's `47`-pixel height and keeps the savings percentage right-aligned without a separate frame or fill. The first calculation keeps the original size visible without a savings claim until the native estimate arrives. Settings changes keep the previous estimate visible until the refreshed native estimate arrives, preventing transient size reversals, no-savings hints, and compress-button flicker. A genuine `0%` estimate still shows the no-savings hint and disables compression.

During `processing`, `PopScope(canPop: false)` blocks route pops, including Android system back and the iOS edge-swipe gesture. Hold-to-cancel is the only exit from processing back to settings. During file copying, route pops are intercepted by the import-exit confirmation instead.

### Done-screen actions

On a successful result:

| Placement | Actions |
|---|---|
| Bottom row | `VS` compare, filled primary save, icon-only share |
| Save sheet | Per-video delete selection before saving; unavailable originals are greyed out and long lists fade at scroll edges |

The comparison sheet overlays original and compressed videos in a shared full-frame viewport. Drag the vertical divider to reveal the compressed result on the right; play/pause and timeline controls affect both videos. The size pair shows `HDR` for retained HDR or `HDR → SDR` when the result was converted.

Failed compression replaces save with retry and disables `VS`. Already-optimized results keep `VS` disabled without a primary filled action.

Top and system back actions ask for confirmation when successful outputs have not been saved. Saved and all-failed results leave immediately.

`CompressionBottomActions` places an outlined icon-only plus button and the filled Compress button in the same bottom row. During initial or add-more import, settings remain interactive while add is disabled, back requires confirmation, and Compress shows a spinner plus batch progress. When import completes, selected videos, thumbnails, and estimates refresh without resetting settings.

The ready summary places the thumbnail stack and count beside the size pair and savings. Simple mode offers High, Medium, Low and an inline target size field. For a batch, the field shows the per-video limit and how many files will be skipped because they already fit. Empty, zero and non-reducing limits disable compression. The summary totals the per-video limits capped at original sizes. Switching to Advanced clears the target. Advanced mode exposes
resolution, video bitrate, frame rate, H.264/HEVC codec, and audio controls.
Bitrate uses a hand-drawn horizontal slider for 1–20 Mbps values in 0.5 Mbps steps, a plain
circular thumb, selection haptics, and a quick automatic-mode button.
The advanced list leaves extra scroll space after the final audio control.
The selected-video count badge stays inside the preview bounds so the scroll viewport never clips its circular top edge. HDR sources in the first three thumbnails show an HDR badge; the summary then explains that HDR will be converted to SDR.

## Hold-to-confirm Actions

`HoldToConfirmButton` is used for destructive or interrupting actions:

- Clear cache
- Cancel compression
- Delete originals

A short tap shows a snackbar explaining that the button must be held. Delete originals is reached from the done-screen more sheet, not the persistent bottom row.

---

[Back to SKILLS.md](../../SKILLS.md)
