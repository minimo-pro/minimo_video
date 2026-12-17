# Project Overview

**minimo (video)** is a Flutter app for private, on-device video compression on iOS and Android. Videos are never uploaded to a server.

## Current Capabilities

- Select one or multiple local videos and append more while configuring compression
- Adjust compression settings while cloud-backed or large videos import
- High, medium, and low quality presets
- Manual resolution, bitrate, frame-rate, codec, and audio controls
- Sequential batch compression with overall and per-video progress
- Hold-to-confirm cancellation and original deletion
- Save to the gallery, optionally into the `Minimo` album
- Compare original and compressed videos as aligned overlays with a draggable reveal divider
- Share compressed files
- Light/dark system theme
- Localization for every locale in `lib/l10n`

## Product Boundaries

- Portrait-only UI
- Native codecs through `light_compressor_v2`; no FFmpeg runtime
- Output is kept only when it is at least 10% smaller than the input
- Original files are untouched unless deletion is explicitly confirmed
- Encoder speed presets and container metadata preservation require compressor support and are not implemented

## Entry Points

| Purpose | File |
|---|---|
| App initialization | `lib/main.dart` |
| Routing | `lib/router/app_router.dart` |
| Main selection screen | `lib/screens/start_page.dart` |
| Compression feature | `lib/features/compression/` |
| Import loading UI | `lib/features/compression/presentation/widgets/video_loading_view.dart`, `compression_bottom_actions.dart` |
| Persistent settings | `lib/services/app_settings_service.dart` |

---

[Back to SKILLS.md](../../SKILLS.md)
