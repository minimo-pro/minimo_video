import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../constants/app_icons.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/app_colors.dart';
import '../../../../widgets/minimo_loader.dart';

class SelectedVideosPreview extends StatelessWidget {
  final int selectedCount;
  final List<String?> thumbnailPaths;
  final List<bool> hdrFlags;
  final double scale;
  final bool loadingThumbnails;

  const SelectedVideosPreview({
    super.key,
    required this.selectedCount,
    required this.thumbnailPaths,
    this.hdrFlags = const [],
    this.scale = 1,
    this.loadingThumbnails = false,
  });

  @override
  Widget build(BuildContext context) {
    final positions = _positionsForCount(selectedCount.clamp(1, 3));

    return SizedBox(
      width: 124 * scale,
      height: 92 * scale,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (var i = 0; i < positions.length; i++)
            Positioned(
              left: positions[i].dx * scale,
              top: positions[i].dy * scale,
              child: _VideoThumb(
                path: _thumbnailAt(i),
                hdr: i < hdrFlags.length && hdrFlags[i],
                loading: loadingThumbnails,
                width: 58 * scale,
                height: 46 * scale,
                borderRadius: 9 * scale,
              ),
            ),
          if (selectedCount > 1)
            Positioned(
              left: (positions.last.dx + 43) * scale,
              top: (positions.last.dy - 24).clamp(0, double.infinity) * scale,
              child: _SelectedCountBadge(count: selectedCount, scale: scale),
            ),
        ],
      ),
    );
  }

  List<Offset> _positionsForCount(int count) {
    switch (count) {
      case 1:
        return const [Offset(33, 23)];
      case 2:
        return const [Offset(26, 26), Offset(54, 12)];
      default:
        return const [Offset(16, 22), Offset(52, 6), Offset(70, 34)];
    }
  }

  String? _thumbnailAt(int index) {
    if (index >= thumbnailPaths.length) return null;
    return thumbnailPaths[index];
  }
}

class _VideoThumb extends StatelessWidget {
  final String? path;
  final bool hdr;
  final bool loading;
  final double width;
  final double height;
  final double borderRadius;

  const _VideoThumb({
    required this.path,
    required this.hdr,
    required this.loading,
    required this.width,
    required this.height,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final thumb = _buildThumb(context);
    if (!hdr) return thumb;
    final unit = width / 58;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        thumb,
        Positioned(
          left: 5 * unit,
          bottom: 5 * unit,
          child: DecoratedBox(
            key: const ValueKey('video-preview-hdr-badge'),
            decoration: BoxDecoration(
              color: CompressionUiColors.red,
              borderRadius: BorderRadius.circular(7 * unit),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 5 * unit,
                vertical: 3 * unit,
              ),
              child: Text(
                'HDR',
                style: TextStyle(
                  color: CompressionUiColors.white,
                  fontSize: 11,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildThumb(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 8 * (width / 58),
            offset: Offset(0, 3 * (width / 58)),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: Theme.of(context).brightness == Brightness.light
                  ? CompressionUiColors.white
                  : Theme.of(context).colorScheme.outline,
              width: 2 * (width / 58),
            ),
          ),
          child: path == null && loading
              ? SizedBox(
                  width: width,
                  height: height,
                  child: Center(
                    child: MinimoLoader(
                      size: 26 * (width / 58),
                      semanticsLabel: Localizations.of<S>(
                        context,
                        S,
                      )?.loadingVideos,
                    ),
                  ),
                )
              : path == null || path!.isEmpty
              ? SizedBox(
                  key: const ValueKey('video-preview-unavailable'),
                  width: width,
                  height: height,
                  child: Center(
                    child: Container(
                      width: 29 * (width / 58),
                      height: 29 * (width / 58),
                      padding: EdgeInsets.all(8 * (width / 58)),
                      decoration: BoxDecoration(
                        color: CompressionUiColors.red.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: CompressionUiColors.red.withValues(
                            alpha: 0.28,
                          ),
                        ),
                      ),
                      child: SvgPicture.asset(
                        AppIcons.play,
                        colorFilter: const ColorFilter.mode(
                          CompressionUiColors.red,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                )
              : Image.file(
                  File(path!),
                  width: width,
                  height: height,
                  fit: BoxFit.cover,
                ),
        ),
      ),
    );
  }
}

class _SelectedCountBadge extends StatelessWidget {
  final int count;
  final double scale;

  const _SelectedCountBadge({required this.count, required this.scale});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34 * scale,
      height: 34 * scale,
      decoration: BoxDecoration(
        color: CompressionUiColors.red,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 7 * scale,
            offset: Offset(0, 2 * scale),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3 * scale),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            '$count',
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              color: CompressionUiColors.white,
              fontSize: 21 * scale,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}
