import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../services/utils.dart';
import '../../../../theme/app_colors.dart';
import '../../bloc/compress_bloc.dart';
import '../../bloc/compress_event.dart';
import '../../bloc/compress_state.dart';
import '../../domain/compression_settings.dart';

class TargetSizeCard extends StatefulWidget {
  final CompressState state;
  final bool compact;
  const TargetSizeCard({super.key, required this.state, required this.compact});

  @override
  State<TargetSizeCard> createState() => _TargetSizeCardState();
}

class _TargetSizeCardState extends State<TargetSizeCard> {
  static const mb = Utils.bytesPerMb;
  final _focus = FocusNode();
  late final _controller = TextEditingController(text: _initialValue());

  String _initialValue() {
    final current = widget.state.settings.targetBytes;
    if (current != null) {
      return current == 0
          ? ''
          : (current / mb)
                .toStringAsFixed(2)
                .replaceFirst(RegExp(r'\.?0+$'), '');
    }
    for (final n in [25, 10, 5, 1]) {
      if (widget.state.canTarget(n * mb)) return '$n';
    }
    return '';
  }

  @override
  void didUpdateWidget(TargetSizeCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.state.videos.isEmpty &&
        widget.state.videos.isNotEmpty &&
        widget.state.settings.targetBytes == null) {
      _controller.text = _initialValue();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _select(String text) {
    final value = double.tryParse(text.replaceAll(',', '.')) ?? 0;
    final bytes = (value * mb).round();
    if (widget.state.settings.targetBytes == bytes) return;
    context.read<CompressBloc>().add(
      CompressSettingsChanged(CompressionSettings(targetBytes: bytes)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = Theme.of(context).colorScheme;
    final target = widget.state.settings.targetBytes;
    final active = target != null;
    final ink = active ? colors.onPrimary : colors.onSurface;
    final videos = widget.state.videos;
    final withinLimit = target == null || target == 0
        ? 0
        : videos.where((video) => video.size <= target).length;
    final allFit = videos.isNotEmpty && withinLimit == videos.length;
    final hint = switch (target) {
      null => null,
      0 => strings.positiveTarget,
      _ when allFit && videos.length == 1 => strings.smallerTarget,
      _ when allFit => strings.allWithinLimit,
      _ when withinLimit > 0 => strings.skipWithinLimit(
        withinLimit,
        videos.length,
      ),
      _ => null,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            _select(_controller.text);
            if (_controller.text.isEmpty) _focus.requestFocus();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            constraints: BoxConstraints(minHeight: widget.compact ? 53 : 60),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: active
                  ? CompressionUiColors.red
                  : colors.surfaceContainerHighest,
              border: active ? null : Border.all(color: colors.outline),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          strings.targetSize,
                          style: TextStyle(
                            color: ink,
                            fontSize: widget.compact ? 22 : 25,
                            height: 1,
                          ),
                        ),
                      ),
                      if (widget.state.videos.length > 1)
                        Text(
                          strings.perVideo,
                          style: TextStyle(color: ink, fontSize: 13),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 114,
                  child: TextField(
                    controller: _controller,
                    focusNode: _focus,
                    textAlign: TextAlign.center,
                    selectAllOnFocus: true,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.done,
                    onTap: () => _select(_controller.text),
                    onTapOutside: (_) => _focus.unfocus(),
                    onChanged: _select,
                    inputFormatters: [
                      TextInputFormatter.withFunction(
                        (old, next) =>
                            RegExp(
                              r'^\d{0,6}([.,]\d{0,2})?$',
                            ).hasMatch(next.text)
                            ? next
                            : old,
                      ),
                    ],
                    style: TextStyle(fontSize: 21, color: colors.onSurface),
                    decoration: InputDecoration(
                      isDense: true,
                      filled: true,
                      fillColor: colors.surface,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      suffixText: 'MB',
                      suffixStyle: TextStyle(
                        color: colors.onSurfaceVariant,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (hint != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              hint,
              style: TextStyle(
                color: target == 0 || allFit
                    ? colors.error
                    : colors.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}
