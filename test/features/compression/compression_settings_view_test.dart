import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_video/features/compression/bloc/compress_bloc.dart';
import 'package:minimo_video/features/compression/bloc/compress_state.dart';
import 'package:minimo_video/features/compression/data/video_compressor_adapter.dart';
import 'package:minimo_video/features/compression/domain/compression_settings.dart';
import 'package:minimo_video/features/compression/domain/picked_video.dart';
import 'package:minimo_video/features/compression/presentation/widgets/compression_bottom_actions.dart';
import 'package:minimo_video/features/compression/presentation/widgets/compression_settings_view.dart';
import 'package:minimo_video/features/compression/presentation/widgets/selected_videos_summary.dart';
import 'package:minimo_video/l10n/app_localizations.dart';
import 'package:minimo_video/widgets/minimo_loader.dart';
import 'package:minimo_video/widgets/rolling_counter_text.dart';

void main() {
  testWidgets('inline limit validates each input against the original', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(640, 1040);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    const mb = 1_000_000;
    final bloc = CompressBloc(
      videoCompressorAdapter: _PreviewAdapter(),
      initialVideos: const [
        PickedVideo(path: '/v', name: 'v', size: 20_500_000),
      ],
    );
    addTearDown(bloc.close);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: S.supportedLocales,
        home: BlocProvider.value(
          value: bloc,
          child: Scaffold(
            body: BlocBuilder<CompressBloc, CompressState>(
              builder: (_, state) =>
                  CompressionSettingsView(state: state, onAddVideos: null),
            ),
          ),
        ),
      ),
    );
    final input = find.byType(TextField);
    bool enabled() =>
        tester
            .widget<CompressionBottomActions>(
              find.byType(CompressionBottomActions),
            )
            .onCompress !=
        null;
    await tester.tap(input);
    await tester.pump();
    await tester.pump();
    expect(bloc.state.settings.targetBytes, 10 * mb);
    expect(find.text('25 MB'), findsNothing);
    tester.view.viewInsets = const FakeViewPadding(bottom: 420);
    for (final text in ['20,5', '21', '0', '']) {
      await tester.enterText(input, text);
      await tester.pump();
      await tester.pump();
      expect(enabled(), isFalse);
    }
    await tester.enterText(input, '20');
    await tester.pump();
    await tester.pump();
    expect(bloc.state.settings.targetBytes, 20_000_000);
    expect(enabled(), isTrue);
    await tester.enterText(input, '19,5');
    await tester.pump();
    await tester.pump();
    expect(bloc.state.targetTotal, 19.5 * mb);
    expect(enabled(), isTrue);
    tester.view.resetViewInsets();
    await tester.pump(const Duration(milliseconds: 200));
  });

  testWidgets(
    'batch limit explains skipped videos and disables only when all fit',
    (tester) async {
      final bloc = CompressBloc();
      addTearDown(bloc.close);
      const mb = 1_000_000;
      for (final (limit, skipped) in [(5, 0), (15, 1), (25, 2), (60, 3)]) {
        final state = CompressState.initial(const [
          PickedVideo(path: '/a', name: 'a', size: 10 * mb),
          PickedVideo(path: '/b', name: 'b', size: 25 * mb),
          PickedVideo(path: '/c', name: 'c', size: 50 * mb),
        ], settings: CompressionSettings(targetBytes: limit * mb));
        await tester.pumpWidget(_app(state, bloc));
        expect(find.text('limit per video'), findsOneWidget);
        expect(find.text('enter a smaller size'), findsNothing);
        expect(
          find.textContaining('we’ll skip $skipped of 3'),
          skipped > 0 && skipped < 3 ? findsOneWidget : findsNothing,
        );
        expect(
          find.textContaining('all videos are already within'),
          skipped == 3 ? findsOneWidget : findsNothing,
        );
        final actions = tester.widget<CompressionBottomActions>(
          find.byType(CompressionBottomActions),
        );
        expect(actions.onCompress != null, skipped < 3);
      }
    },
  );

  testWidgets('does not show an optimistic size before the first estimate', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1000);
    addTearDown(tester.view.resetPhysicalSize);
    const source = PickedVideo(
      path: '/video.mp4',
      name: 'video.mp4',
      size: 1000,
    );
    final state = CompressState.initial(const [source]);
    final bloc = CompressBloc();
    addTearDown(bloc.close);

    await tester.pumpWidget(_app(state, bloc));

    final displayedValues = tester
        .widgetList<RollingCounterText>(find.byType(RollingCounterText))
        .map((widget) => widget.value);
    expect(displayedValues, isEmpty);
    expect(
      find.text("try another mode — this won't make it smaller"),
      findsNothing,
    );
    expect(
      find.descendant(
        of: find.byType(SelectedVideosSummary),
        matching: find.byType(MinimoLoader),
      ),
      findsNothing,
    );
  });

  testWidgets('shows familiar quality levels without trust copy', (
    tester,
  ) async {
    final bloc = CompressBloc();
    addTearDown(bloc.close);

    await tester.pumpWidget(_app(CompressState.initial(const []), bloc));

    expect(find.text('quality'), findsOneWidget);
    expect(find.text('high'), findsOneWidget);
    expect(find.text('medium'), findsOneWidget);
    expect(find.text('low'), findsOneWidget);
    expect(find.text('on device • open source'), findsNothing);
    expect(
      find.text('keeps the original if it saves less than 10%'),
      findsNothing,
    );
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('shows the HDR conversion hint on $platform', (tester) async {
      tester.view.physicalSize = const Size(800, 1000);
      addTearDown(tester.view.resetPhysicalSize);
      const source = PickedVideo(
        path: '/video.mp4',
        name: 'video.mp4',
        size: 1000,
      );
      final state = CompressState.initial(const [source]).copyWith(
        hdrVideoPaths: {'/video.mp4'},
        estimatedSize: 800,
        isEstimating: false,
      );
      final bloc = CompressBloc();
      addTearDown(bloc.close);

      await tester.pumpWidget(_app(state, bloc, platform: platform));

      expect(find.byKey(const ValueKey('hdr-conversion-hint')), findsOneWidget);
      expect(find.text('HDR'), findsOneWidget);
      expect(
        find.text(
          platform == TargetPlatform.iOS
              ? 'HDR videos use HEVC to keep HDR when supported. Otherwise, they convert to SDR.'
              : 'HDR video will be converted to SDR — colours may change slightly',
        ),
        findsOneWidget,
      );
    });
  }
}

Widget _app(
  CompressState state,
  CompressBloc bloc, {
  TargetPlatform? platform,
}) {
  return MaterialApp(
    theme: ThemeData(platform: platform),
    localizationsDelegates: const [
      S.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: S.supportedLocales,
    home: BlocProvider.value(
      value: bloc,
      child: Scaffold(
        body: CompressionSettingsView(state: state, onAddVideos: null),
      ),
    ),
  );
}

class _PreviewAdapter extends VideoCompressorAdapter {
  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<({int? bytes, Set<String> hdrPaths})> estimateCompressedSize(
    Iterable<String> inputPaths,
    CompressionSettings settings, {
    bool Function()? isCancelled,
  }) async => (bytes: 10_000_000, hdrPaths: <String>{});
}
