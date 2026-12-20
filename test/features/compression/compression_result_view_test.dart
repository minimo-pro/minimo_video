import 'package:light_compressor_v2/light_compressor_v2.dart' as light;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minimo_video/constants/app_icons.dart';
import 'package:minimo_video/features/compression/bloc/compress_bloc.dart';
import 'package:minimo_video/features/compression/bloc/compress_state.dart';
import 'package:minimo_video/features/compression/data/video_compressor_adapter.dart';
import 'package:minimo_video/features/compression/domain/compression_result.dart';
import 'package:minimo_video/features/compression/domain/compression_settings.dart';
import 'package:minimo_video/features/compression/domain/picked_video.dart';
import 'package:minimo_video/features/compression/presentation/widgets/compression_result_view.dart';
import 'package:minimo_video/l10n/app_localizations.dart';
import 'package:minimo_video/widgets/animated_asset_checkbox.dart';
import 'package:minimo_video/widgets/app_action_button.dart';
import 'package:minimo_video/widgets/minimo_loader.dart';

import 'package:minimo_video/services/app_settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final batch in [false, true]) {
    testWidgets('localized compression failures, batch: $batch', (
      tester,
    ) async {
      final errors = [
        StateError(
          'Not enough free storage space: needs about 850 MB, 320 MB available.',
        ),
        if (batch) ...[
          const light.UnsupportedVideoException(),
          const light.VideoNotFoundException(),
          StateError('private error'),
        ],
      ];
      final sources = List.generate(
        errors.length + (batch ? 1 : 0),
        (i) => PickedVideo(path: '/$i.mp4', name: '$i.mp4', size: 100),
      );
      final state = CompressState.initial(sources).copyWith(
        status: CompressStatus.done,
        compressionError: errors.last,
        videoStatuses: [
          for (final _ in errors) VideoCompressionStatus.failed,
          if (batch) VideoCompressionStatus.compressed,
        ],
        results: [
          for (final (i, error) in errors.indexed)
            CompressedVideo(
              source: sources[i],
              result: CompressionResult(
                success: false,
                failure: VideoCompressorAdapter.failureFor(error),
              ),
            ),
          if (batch)
            CompressedVideo(
              source: sources.last,
              result: const CompressionResult(
                success: true,
                originalSize: 100,
                outputSize: 40,
                outputPath: '/small.mp4',
              ),
            ),
        ],
      );
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ru'),
          localizationsDelegates: const [
            S.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: S.supportedLocales,
          home: Scaffold(
            body: CompressionResultView(state: state, onTryAgain: _noop),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('недостаточно места. нужно около 850 МБ, доступно 320 МБ.'),
        findsOneWidget,
      );
      if (batch) {
        expect(
          find.text('формат видео или кодек не поддерживается.'),
          findsOneWidget,
        );
        expect(find.text('не удалось прочитать видео.'), findsOneWidget);
        expect(
          find.text('попробуйте ещё раз или выберите другое видео.'),
          findsOneWidget,
        );
        expect(find.textContaining('private error'), findsNothing);
      }
    });
  }

  for (final (platform, extension, canCompare) in [
    (TargetPlatform.iOS, 'mp4', true),
    (TargetPlatform.iOS, 'mkv', false),
    (TargetPlatform.android, 'mkv', true),
  ]) {
    testWidgets('result actions for $platform and $extension', (tester) async {
      final source = PickedVideo(
        path: '/video.$extension',
        name: 'video.$extension',
        size: 100,
      );
      final state = CompressState(
        status: CompressStatus.done,
        videos: [source],
        thumbnailPaths: [null],
        videoStatuses: [VideoCompressionStatus.compressed],
        results: [
          CompressedVideo(
            source: source,
            result: CompressionResult(
              success: true,
              originalSize: 100,
              outputSize: 40,
              outputPath: '/small.mp4',
            ),
          ),
        ],
        compressionRunId: 1,
        processingIndex: 0,
        progress: 1,
        elapsed: Duration.zero,
        settings: CompressionSettings(),
        isSaving: false,
      );

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const [
            S.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: S.supportedLocales,
          theme: ThemeData(platform: platform),
          home: Scaffold(
            body: CompressionResultView(state: state, onTryAgain: _noop),
          ),
        ),
      );

      final compare = find.byWidgetPredicate(
        (widget) => widget is AppActionButton && widget.icon == AppIcons.vs,
      );
      expect(
        tester.widget<AppActionButton>(compare).onPressed != null,
        canCompare,
      );
      final save = find.text('save');
      final share = find.byWidgetPredicate(
        (widget) => widget is AppActionButton && widget.icon == AppIcons.share,
      );

      expect(tester.getCenter(compare).dx, lessThan(tester.getCenter(save).dx));
      expect(tester.getCenter(save).dx, lessThan(tester.getCenter(share).dx));
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is Tooltip && widget.message == 'share or save to…',
        ),
        findsOneWidget,
      );
    });
  }

  testWidgets('shows notice when requested HEVC falls back to H.264', (
    tester,
  ) async {
    const source = PickedVideo(
      path: '/video.mp4',
      name: 'video.mp4',
      size: 100,
    );
    const state = CompressState(
      status: CompressStatus.done,
      videos: [source],
      thumbnailPaths: [null],
      videoStatuses: [VideoCompressionStatus.compressed],
      results: [
        CompressedVideo(
          source: source,
          result: CompressionResult(
            success: true,
            originalSize: 100,
            outputSize: 40,
            outputPath: '/small.mp4',
            usedCodec: CompressionCodec.h264,
          ),
        ),
      ],
      compressionRunId: 1,
      processingIndex: 0,
      progress: 1,
      elapsed: Duration.zero,
      settings: CompressionSettings(codec: CompressionCodec.hevc),
      isSaving: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: S.supportedLocales,
        home: const Scaffold(
          body: CompressionResultView(state: state, onTryAgain: _noop),
        ),
      ),
    );

    expect(
      find.text("HEVC wasn't available, so this video was saved as H.264"),
      findsOneWidget,
    );
  });

  testWidgets('save skips the options sheet on Android', (tester) async {
    const source = PickedVideo(
      path: '/video.mp4',
      name: 'video.mp4',
      size: 100,
      sourceIdentifier: 'photos-id',
      canDeleteOriginal: true,
    );
    const state = CompressState(
      status: CompressStatus.done,
      videos: [source],
      thumbnailPaths: [null],
      videoStatuses: [VideoCompressionStatus.compressed],
      results: [
        CompressedVideo(
          source: source,
          result: CompressionResult(
            success: true,
            originalSize: 100,
            outputSize: 40,
            outputPath: '/small.mp4',
          ),
        ),
      ],
      compressionRunId: 1,
      processingIndex: 0,
      progress: 1,
      elapsed: Duration.zero,
      settings: CompressionSettings(),
      isSaving: false,
    );

    final bloc = CompressBloc(videoCompressorAdapter: _NoopCompressor());
    addTearDown(bloc.close);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.android),
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: S.supportedLocales,
        home: BlocProvider.value(
          value: bloc,
          child: const Scaffold(
            body: CompressionResultView(state: state, onTryAgain: _noop),
          ),
        ),
      ),
    );

    await tester.tap(find.text('save'));
    await tester.pumpAndSettle();

    expect(find.text('save as new'), findsNothing);
    expect(find.byType(AnimatedAssetCheckbox), findsNothing);
  });

  testWidgets(
    'private-picker metadata enables beside but disables replacement',
    (tester) async {
      const source = PickedVideo(
        path: '/video.mp4',
        name: 'video.mp4',
        size: 100,
        sourceIdentifier: 'private-id',
        canPreserveMetadata: true,
        canDeleteOriginal: false,
        captureDate: '2026-09-10T08:00:00Z',
      );
      final bloc = CompressBloc(videoCompressorAdapter: _NoopCompressor());
      addTearDown(bloc.close);

      await tester.pumpWidget(_resultApp(source, bloc));
      await tester.tap(find.text('save'));
      await tester.pumpAndSettle();

      expect(
        tester
            .widget<Opacity>(
              find.byKey(const ValueKey('gallery-save-mode-besideOriginal')),
            )
            .opacity,
        1,
      );
      expect(
        tester
            .widget<Opacity>(
              find.byKey(const ValueKey('gallery-save-mode-replaceOriginal')),
            )
            .opacity,
        0.38,
      );
    },
  );

  testWidgets('only non-destructive save choices survive reopening', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final settings = AppSettingsService.instance;
    await settings.load();
    const source = PickedVideo(
      path: '/video.mp4',
      name: 'video.mp4',
      size: 100,
      sourceIdentifier: 'photos-id',
      canPreserveMetadata: true,
      canDeleteOriginal: true,
    );
    final bloc = CompressBloc(videoCompressorAdapter: _NoopCompressor());
    addTearDown(bloc.close);
    const file = PickedVideo(path: '/file.mp4', name: 'file.mp4', size: 100);
    Finder mode(String name) => find.byKey(ValueKey('gallery-save-mode-$name'));
    for (final (video, expected, choice) in [
      (source, 'copy', 'besideOriginal'),
      (file, 'copy', 'copy'),
      (source, 'besideOriginal', 'replaceOriginal'),
      (source, 'besideOriginal', 'copy'),
      (source, 'copy', 'replaceOriginal'),
      (source, 'copy', 'copy'),
    ]) {
      await settings.load();
      await tester.pumpWidget(_resultApp(video, bloc));
      await tester.tap(find.text('save'));
      await tester.pumpAndSettle();
      bool selected(String name) => tester
          .widget<AnimatedAssetCheckbox>(
            find.descendant(
              of: mode(name),
              matching: find.byType(AnimatedAssetCheckbox),
            ),
          )
          .value;
      expect(selected(expected), isTrue);
      expect(selected('replaceOriginal'), isFalse);
      await tester.ensureVisible(mode(choice));
      await tester.pumpAndSettle();
      await tester.tap(mode(choice));
      await tester.pumpAndSettle();
      expect(selected(choice), isTrue);
      Navigator.of(tester.element(mode(choice))).pop();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('full Photos access keeps both metadata save modes enabled', (
    tester,
  ) async {
    const source = PickedVideo(
      path: '/video.mp4',
      name: 'video.mp4',
      size: 100,
      sourceIdentifier: 'photos-id',
      canPreserveMetadata: true,
      canDeleteOriginal: true,
    );
    final bloc = CompressBloc(videoCompressorAdapter: _NoopCompressor());
    addTearDown(bloc.close);

    await tester.pumpWidget(_resultApp(source, bloc));
    await tester.tap(find.text('save'));
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<Opacity>(
            find.byKey(const ValueKey('gallery-save-mode-besideOriginal')),
          )
          .opacity,
      1,
    );
    expect(
      tester
          .widget<Opacity>(
            find.byKey(const ValueKey('gallery-save-mode-replaceOriginal')),
          )
          .opacity,
      1,
    );
  });

  testWidgets('saved action shows checkmark and remains available', (
    tester,
  ) async {
    const source = PickedVideo(
      path: '/video.mp4',
      name: 'video.mp4',
      size: 100,
    );
    const state = CompressState(
      status: CompressStatus.done,
      videos: [source],
      thumbnailPaths: [null],
      videoStatuses: [VideoCompressionStatus.compressed],
      results: [
        CompressedVideo(
          source: source,
          result: CompressionResult(
            success: true,
            originalSize: 100,
            outputSize: 40,
            outputPath: '/small.mp4',
          ),
        ),
      ],
      compressionRunId: 1,
      processingIndex: 0,
      progress: 1,
      elapsed: Duration.zero,
      settings: CompressionSettings(),
      isSaving: false,
      isSaved: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: S.supportedLocales,
        home: const Scaffold(
          body: CompressionResultView(state: state, onTryAgain: _noop),
        ),
      ),
    );

    final action = tester.widget<AppActionButton>(
      find.byWidgetPredicate(
        (widget) => widget is AppActionButton && widget.label == 'saved',
      ),
    );
    expect(action.icon, AppIcons.check);
    expect(action.onPressed, isNotNull);
  });

  testWidgets('save button shows a loader while saving', (tester) async {
    const source = PickedVideo(
      path: '/video.mp4',
      name: 'video.mp4',
      size: 100,
    );
    const state = CompressState(
      status: CompressStatus.done,
      videos: [source],
      thumbnailPaths: [null],
      videoStatuses: [VideoCompressionStatus.compressed],
      results: [
        CompressedVideo(
          source: source,
          result: CompressionResult(
            success: true,
            originalSize: 100,
            outputSize: 40,
            outputPath: '/small.mp4',
          ),
        ),
      ],
      compressionRunId: 1,
      processingIndex: 0,
      progress: 1,
      elapsed: Duration.zero,
      settings: CompressionSettings(),
      isSaving: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: S.supportedLocales,
        home: const Scaffold(
          body: CompressionResultView(state: state, onTryAgain: _noop),
        ),
      ),
    );

    final action = tester.widget<AppActionButton>(
      find.byWidgetPredicate(
        (widget) => widget is AppActionButton && widget.label == 'save',
      ),
    );
    expect(action.loading, isTrue);
    expect(action.onPressed, isNull);
    expect(
      tester.widget<MinimoLoader>(find.byType(MinimoLoader)).semanticsLabel,
      'save',
    );
  });
}

void _noop() {}

Widget _resultApp(PickedVideo source, CompressBloc bloc) {
  final state = CompressState(
    status: CompressStatus.done,
    videos: [source],
    thumbnailPaths: const [null],
    videoStatuses: const [VideoCompressionStatus.compressed],
    results: [
      CompressedVideo(
        source: source,
        result: const CompressionResult(
          success: true,
          originalSize: 100,
          outputSize: 40,
          outputPath: '/small.mp4',
        ),
      ),
    ],
    compressionRunId: 1,
    processingIndex: 0,
    progress: 1,
    elapsed: Duration.zero,
    settings: const CompressionSettings(),
    isSaving: false,
  );
  return MaterialApp(
    theme: ThemeData(platform: TargetPlatform.iOS),
    localizationsDelegates: const [
      S.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: S.supportedLocales,
    home: BlocProvider.value(
      value: bloc,
      child: Scaffold(
        body: CompressionResultView(state: state, onTryAgain: _noop),
      ),
    ),
  );
}

class _NoopCompressor extends VideoCompressorAdapter {
  @override
  Future<({int? bytes, Set<String> hdrPaths})> estimateCompressedSize(
    Iterable<String> inputPaths,
    CompressionSettings settings, {
    bool Function()? isCancelled,
  }) async => (bytes: 0, hdrPaths: const <String>{});

  @override
  Future<String?> createThumbnail(String inputPath) async => null;
}
