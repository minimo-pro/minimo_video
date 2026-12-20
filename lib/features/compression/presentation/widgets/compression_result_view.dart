import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../constants/app_icons.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../services/app_settings_service.dart';
import '../../../../services/utils.dart';
import '../../../../theme/app_colors.dart';
import '../../../../widgets/animated_asset_checkbox.dart';
import '../../../../widgets/app_action_button.dart';
import '../../../../widgets/app_sheet.dart';
import '../../../../widgets/app_snack_bar.dart';
import '../../bloc/compress_bloc.dart';
import '../../bloc/compress_event.dart';
import '../../bloc/compress_state.dart';
import 'compression_comparison_sheet.dart';
import 'selected_videos_preview.dart';
import 'video_status_list.dart';

class CompressionResultView extends StatelessWidget {
  final CompressState state;
  final VoidCallback onTryAgain;

  const CompressionResultView({
    super.key,
    required this.state,
    required this.onTryAgain,
  });

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final successResults = state.successResults;
    final comparableResults = Theme.of(context).platform == TargetPlatform.iOS
        ? successResults
              .where((item) => !item.source.path.toLowerCase().endsWith('.mkv'))
              .toList()
        : successResults;
    final allFailed = successResults.isEmpty;
    final alreadyOptimized = allFailed && state.compressionError == null;
    final failureDescription =
        state.videos.length == 1 && state.results.isNotEmpty
        ? compressionFailureMessage(strings, state.results.first.result.failure)
        : strings.compressionFailedDescription;
    final originalSize = state.resultsOriginalSize;
    final compressedSize = state.compressedSize;
    final savedBytes = (originalSize - compressedSize).clamp(0, originalSize);

    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxHeight < 520;
              return Column(
                children: [
                  SelectedVideosPreview(
                    selectedCount: state.videos.length,
                    thumbnailPaths: state.thumbnailPaths,
                    hdrFlags: state.hdrFlags,
                    scale: compact ? 1.32 : 1.72,
                  ),
                  SizedBox(height: compact ? 7 : 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: allFailed
                              ? CompressionUiColors.red
                              : CompressionUiColors.green,
                          shape: BoxShape.circle,
                        ),
                        child: SizedBox.square(dimension: compact ? 10 : 12),
                      ),
                      const SizedBox(width: 9),
                      Flexible(
                        child: Text(
                          allFailed
                              ? alreadyOptimized
                                    ? strings.alreadyOptimized
                                    : strings.compressionFailed
                              : successResults.length == state.results.length
                              ? strings.compressionCompleted
                              : strings.videosCompressed(
                                  successResults.length,
                                  state.results.length,
                                ),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: compact ? 21 : 25,
                            height: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: compact ? 6 : 8),
                  if (!allFailed ||
                      alreadyOptimized ||
                      state.videos.length == 1)
                    Text(
                      allFailed
                          ? alreadyOptimized
                                ? strings.alreadyOptimizedDescription
                                : failureDescription
                          : strings.youSavedSize(
                              Utils.formatSize(savedBytes).toLowerCase(),
                            ),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: compact ? 16 : 19,
                        height: compact ? 1.1 : 1,
                      ),
                    ),
                  if (!allFailed && state.usedCodecFallback) ...[
                    SizedBox(height: compact ? 4 : 6),
                    Text(
                      strings.hevcFallbackNotice,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: compact ? 13 : 15,
                        height: 1.1,
                      ),
                    ),
                  ],
                  SizedBox(height: compact ? 8 : 12),
                  Flexible(
                    fit: FlexFit.loose,
                    child: VideoStatusList(state: state),
                  ),
                  SizedBox(height: compact ? 4 : 8),
                ],
              );
            },
          ),
        ),
        LayoutBuilder(
          builder: (context, _) {
            final compact = MediaQuery.sizeOf(context).height < 720;
            final buttonGap = compact ? 8.0 : 10.0;
            return Column(
              children: [
                SizedBox(height: compact ? 8 : 12),
                Row(
                  children: [
                    Tooltip(
                      message: strings.compareVideos,
                      child: AppActionButton(
                        width: 47,
                        icon: AppIcons.vs,
                        iconWidth: 22,
                        iconHeight: 30,
                        onPressed: comparableResults.isEmpty
                            ? null
                            : () => _showComparison(context, comparableResults),
                      ),
                    ),
                    SizedBox(width: buttonGap),
                    if (!alreadyOptimized)
                      Expanded(
                        child: AppActionButton(
                          width: double.infinity,
                          label: allFailed
                              ? strings.tryAgain
                              : state.isSaved
                              ? strings.saved
                              : strings.save,
                          icon: state.isSaved ? AppIcons.check : null,
                          loading: state.isSaving,
                          fontSize: 20,
                          variant: AppActionButtonVariant.filled,
                          onPressed: state.isSaving
                              ? null
                              : allFailed
                              ? onTryAgain
                              : () => _showSaveOptions(context),
                        ),
                      )
                    else
                      const Spacer(),
                    if (!allFailed) ...[
                      SizedBox(width: buttonGap),
                      Tooltip(
                        message: strings.shareOrSave,
                        child: AppActionButton(
                          width: 47,
                          icon: AppIcons.share,
                          iconWidth: 22,
                          iconHeight: 22,
                          onPressed: () => _shareResults(context),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Future<void> _shareResults(BuildContext context) async {
    final strings = S.of(context);
    final paths = state.successfulOutputPaths;
    if (paths.isEmpty) return;

    final renderBox = context.findRenderObject() as RenderBox?;
    final origin = renderBox == null
        ? null
        : renderBox.localToGlobal(Offset.zero) & renderBox.size;

    try {
      await context.read<CompressBloc>().useFiles(
        () => SharePlus.instance.share(
          ShareParams(
            files: paths
                .map((path) => XFile(path, mimeType: 'video/*'))
                .toList(),
            sharePositionOrigin: origin,
          ),
        ),
      );
    } catch (_) {
      if (!context.mounted) return;
      AppSnackBar.show(
        context,
        message: strings.failedToShare,
        type: AppSnackBarType.error,
      );
    }
  }

  void _showComparison(BuildContext context, List<CompressedVideo> results) {
    showAppSheet(
      context: context,
      heightFraction: 0.86,
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: CompressionComparisonSheet(results: results),
    );
  }

  Future<void> _showSaveOptions(BuildContext context) async {
    if (Theme.of(context).platform == TargetPlatform.android) {
      context.read<CompressBloc>().add(const CompressResultsSaved());
      return;
    }
    final metadataIdentifiers = state.successResults
        .where((item) => item.source.canPreserveMetadata)
        .map((item) => item.source.sourceIdentifier)
        .whereType<String>()
        .toSet();
    final deletableIdentifiers = state.successResults
        .where((item) => item.source.canDeleteOriginal)
        .map((item) => item.source.sourceIdentifier)
        .whereType<String>()
        .toSet();
    final metadataAvailable = metadataIdentifiers.isNotEmpty;
    final replaceAvailable =
        state.successResults.isNotEmpty &&
        state.successResults.every(
          (item) =>
              item.source.canDeleteOriginal &&
              item.source.sourceIdentifier != null,
        );
    final settings = AppSettingsService.instance;
    var selectedMode = metadataAvailable && settings.keepMetadata
        ? _GallerySaveMode.besideOriginal
        : _GallerySaveMode.copy;

    Future<void> selectMode(
      _GallerySaveMode mode,
      StateSetter setSheetState,
    ) async {
      setSheetState(() => selectedMode = mode);
      if (metadataAvailable && mode != _GallerySaveMode.replaceOriginal) {
        await settings.setKeepMetadata(mode == _GallerySaveMode.besideOriginal);
      }
    }

    final mode = await showAppSheet<_GallerySaveMode>(
      context: context,
      heightFraction: 0.62,
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: StatefulBuilder(
        builder: (sheetContext, setSheetState) {
          final strings = S.of(sheetContext);
          Widget option(
            _GallerySaveMode mode,
            String title,
            String description, {
            bool enabled = true,
          }) {
            final selected = selectedMode == mode;
            return Opacity(
              key: ValueKey('gallery-save-mode-${mode.name}'),
              opacity: enabled ? 1 : 0.38,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: enabled ? () => selectMode(mode, setSheetState) : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IgnorePointer(
                        child: AnimatedAssetCheckbox(
                          value: selected,
                          onChanged: (_) {},
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              description,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          return SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 14),
              child: Column(
                children: [
                  Text(
                    strings.saveOptionsTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 14),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        option(
                          _GallerySaveMode.copy,
                          strings.saveAsNew,
                          strings.saveAsNewDescription,
                        ),
                        option(
                          _GallerySaveMode.besideOriginal,
                          strings.saveBesideOriginal,
                          strings.saveBesideOriginalDescription,
                          enabled: metadataAvailable,
                        ),
                        option(
                          _GallerySaveMode.replaceOriginal,
                          strings.replaceOriginal,
                          strings.replaceOriginalDescription,
                          enabled: replaceAvailable,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  AppActionButton(
                    width: double.infinity,
                    label: strings.save,
                    variant: AppActionButtonVariant.filled,
                    fontSize: 20,
                    onPressed: state.isSaving
                        ? null
                        : () => Navigator.of(sheetContext).pop(selectedMode),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    if (!context.mounted || mode == null) return;
    final preserveMetadata = mode == _GallerySaveMode.copy
        ? const <String>{}
        : metadataIdentifiers;
    final deleteOriginals = mode == _GallerySaveMode.replaceOriginal
        ? deletableIdentifiers
        : const <String>{};
    context.read<CompressBloc>().add(
      CompressResultsSaved(
        preserveMetadataSourceIdentifiers: preserveMetadata,
        deleteSourceIdentifiers: deleteOriginals,
      ),
    );
  }
}

enum _GallerySaveMode { copy, besideOriginal, replaceOriginal }
