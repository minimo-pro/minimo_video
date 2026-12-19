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
        Row(
          key: sizeRowKey,
          children: [
            Flexible(
              flex: 3,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: EdgeInsets.only(right: selectedCount > 1 ? 26 : 0),
                  child: SelectedVideosPreview(
                    selectedCount: selectedCount,
                    thumbnailPaths: thumbnailPaths,
                    hdrFlags: hdrFlags,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 7,
              child: Column(
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          Utils.formatSize(originalSize).toLowerCase(),
                          style: TextStyle(fontSize: compact ? 22 : 26),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: SvgPicture.asset(
                            AppIcons.arrowForward,
                            width: 22,
                            height: 18,
                            colorFilter: ColorFilter.mode(
                              Theme.of(context).colorScheme.onSurface,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        Align(
                          heightFactor: 0.75,
                          child: AnimatedOpacity(
                            opacity: isEstimating ? 0.45 : 1,
                            duration: const Duration(milliseconds: 180),
                            child: showSavings
                                ? RollingCounterText(
                                    value: estimatedSize,
                                    formatter: (value) => Utils.formatSize(
                                      value.toInt(),
                                    ).toLowerCase(),
                                    style: TextStyle(
                                      color: CompressionUiColors.red,
                                      fontSize: compact ? 22 : 26,
                                    ),
                                  )
                                : const Text(
                                    '…',
                                    style: TextStyle(
                                      color: CompressionUiColors.red,
                                      fontSize: 24,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (!showSavings)
                    const SizedBox(height: 22)
                  else if (savingsPercent == 0)
                    Text(
                      strings.noSavingsHint,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: CompressionUiColors.red,
                        fontSize: 15,
                      ),
                    )
                  else
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Align(
                            heightFactor: 0.8,
                            child: RollingCounterText(
                              value: savingsPercent,
                              formatter: (value) => '${value.toInt()}%',
                              style: const TextStyle(
                                color: CompressionUiColors.red,
                                fontSize: 20,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            strings.smaller,
                            style: const TextStyle(
                              color: CompressionUiColors.red,
                              fontSize: 17,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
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
