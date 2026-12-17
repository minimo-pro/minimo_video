import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../constants/app_icons.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../services/utils.dart';
import '../../../../theme/app_colors.dart';
import '../../../../widgets/rolling_counter_text.dart';
import 'selected_videos_preview.dart';

class SelectedVideosSummary extends StatelessWidget {
  final int selectedCount;
  final List<String?> thumbnailPaths;
  final List<bool> hdrFlags;
  final bool showHdrHint;
  final int originalSize;
  final int estimatedSize;
  final int savingsPercent;
  final bool isEstimating;
  final bool showSavings;
  final Key? sizeRowKey;
  final bool compact;

  const SelectedVideosSummary({
    super.key,
    required this.selectedCount,
    required this.thumbnailPaths,
    this.hdrFlags = const [],
    this.showHdrHint = false,
    required this.originalSize,
    required this.estimatedSize,
    required this.savingsPercent,
    required this.isEstimating,
    this.showSavings = true,
    this.sizeRowKey,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);

    return Column(
      children: [
        SelectedVideosPreview(
          selectedCount: selectedCount,
          thumbnailPaths: thumbnailPaths,
          hdrFlags: hdrFlags,
          scale: compact ? 0.82 : 1,
        ),
        SizedBox(height: compact ? 0 : 4),
        SizedBox(
          key: sizeRowKey,
          width: double.infinity,
          child: Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      Utils.formatSize(originalSize).toLowerCase(),
                      maxLines: 1,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: compact ? 23 : 28,
                        height: 1,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: compact ? 10 : 13),
              SizedBox(
                width: compact ? 24 : 29,
                height: compact ? 20 : 24,
                child: SvgPicture.asset(
                  AppIcons.arrowForward,
                  width: compact ? 24 : 29,
                  height: compact ? 20 : 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.onSurface,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(width: compact ? 10 : 13),
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: AnimatedOpacity(
                      opacity: isEstimating ? 0.45 : 1,
                      duration: const Duration(milliseconds: 180),
                      child: showSavings
                          ? RollingCounterText(
                              value: estimatedSize,
                              formatter: (value) =>
                                  Utils.formatSize(value.toInt()).toLowerCase(),
                              style: TextStyle(
                                color: CompressionUiColors.red,
                                fontSize: compact ? 23 : 28,
                                height: 1,
                              ),
                            )
                          : Text(
                              '…',
                              style: TextStyle(
                                color: CompressionUiColors.red,
                                fontSize: compact ? 23 : 28,
                                height: 1,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: compact ? 10 : 18),
        if (!showSavings)
          SizedBox(height: compact ? 35 : 43)
        else if (savingsPercent == 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              strings.noSavingsHint,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: CompressionUiColors.red,
                fontSize: compact ? 16 : 18,
                height: 1.2,
              ),
            ),
          )
        else ...[
          RollingCounterText(
            value: savingsPercent,
            formatter: (value) => '${value.toInt()}%',
            style: TextStyle(
              color: CompressionUiColors.red,
              fontSize: compact ? 22 : 27,
              height: 0.9,
            ),
          ),
          Text(
            strings.smaller,
            style: TextStyle(
              color: CompressionUiColors.red,
              fontSize: compact ? 16 : 19,
              height: 1.15,
            ),
          ),
        ],
        if (showHdrHint)
          Padding(
            padding: EdgeInsets.fromLTRB(24, compact ? 8 : 12, 24, 0),
            child: Text(
              Theme.of(context).platform == TargetPlatform.iOS
                  ? strings.keepHdrHint
                  : strings.hdrToSdrHint,
              key: const ValueKey('hdr-conversion-hint'),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: compact ? 13 : 14,
                height: 1.2,
              ),
            ),
          ),
      ],
    );
  }
}
