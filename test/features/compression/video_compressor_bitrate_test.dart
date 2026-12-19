import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_video/features/compression/data/video_compressor_adapter.dart';
import 'package:minimo_video/features/compression/domain/compression_result.dart';
import 'package:minimo_video/features/compression/domain/compression_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const compressorChannel = MethodChannel('light_compressor');
  const pathChannel = MethodChannel('plugins.flutter.io/path_provider');
  late Directory root;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('minimo_bitrate_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathChannel, (_) async => root.path);
  });
  tearDown(() async {
    for (final channel in [compressorChannel, pathChannel]) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    }
    await root.delete(recursive: true);
  });

  test('size limit skips small files and retries oversized outputs', () async {
    const settings = CompressionSettings(targetBytes: 950000);
    final input = File('${root.path}/input.mp4');
    final output = File('${root.path}/output.mp4');
    final rates = <double>[];
    final progress = <double>[];
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const channel = EventChannel('compression/stream');
    messenger.setMockStreamHandler(
      channel,
      MockStreamHandler.inline(
        onListen: (_, events) {
          events.success(50.0);
          events.success(100.0);
        },
      ),
    );
    addTearDown(() => messenger.setMockStreamHandler(channel, null));
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(compressorChannel, (call) async {
          if (call.method == 'getMediaInfo') return {'durationMs': 4000};
          if (call.method == 'startCompression') {
            rates.add(call.arguments['videoBitrateInMbps'] as double);
            await output.writeAsBytes(
              List.filled(rates.length == 1 ? 960000 : 940000, 0),
            );
            return jsonEncode({'onSuccess': output.path});
          }
          return null;
        });
    final adapter = VideoCompressorAdapter();
    await input.writeAsBytes([1]);
    expect(
      (await adapter.compress(input.path, 'v.mp4', settings)).success,
      isFalse,
    );
    expect(rates, isEmpty);
    await input.writeAsBytes(List.filled(1000000, 0));
    final result = await adapter.compress(
      input.path,
      'v.mp4',
      settings,
      onProgress: progress.add,
    );
    expect(result.success, isTrue);
    expect(result.outputSize, 940000);
    expect(rates.length, 2);
    expect(rates.last, lessThan(rates.first));
    expect(progress, [0.25, 0.5, 0.75, 1.0]);

    progress.clear();
    await adapter.compress(
      input.path,
      'next.mp4',
      settings.copyWith(audioMode: CompressionAudioMode.remove),
      onProgress: progress.add,
    );
    expect(rates.last - rates.first, closeTo(0.128, 1e-9));
    expect(progress, [0.25, 0.5, 1.0]);
  });

  for (final (durationMs, expectedAttempts) in [(2000, 2), (12000, 1)]) {
    test(
      'unmet limit cleans up after $expectedAttempts attempts at ${durationMs}ms',
      () async {
        final input = await File(
          '${root.path}/input.mp4',
        ).writeAsBytes(List.filled(500000, 0));
        final output = File('${root.path}/encoded.mp4');
        var attempts = 0;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(compressorChannel, (call) async {
              if (call.method == 'getMediaInfo') {
                return {'durationMs': durationMs};
              }
              if (call.method == 'startCompression') {
                expect(output.existsSync(), isFalse);
                attempts++;
                await output.writeAsBytes(List.filled(300001, 0));
                return jsonEncode({'onSuccess': output.path});
              }
              return null;
            });
        final adapter = VideoCompressorAdapter();
        await expectLater(
          adapter.compress(
            input.path,
            'v.mp4',
            const CompressionSettings(targetBytes: 300000),
          ),
          throwsA(isA<TargetSizeUnreachable>()),
        );
        expect(attempts, expectedAttempts);
        expect(output.existsSync(), isFalse);
        expect(input.lengthSync(), 500000);
      },
    );
  }

  for (final (platform, bitrate, outputIsHdr) in [
    (TargetPlatform.iOS, 1.5, true),
    (TargetPlatform.iOS, null, false),
    (TargetPlatform.android, 1.5, false),
  ]) {
    test(
      'compresses on $platform with bitrate $bitrate and HDR $outputIsHdr',
      () async {
        debugDefaultTargetPlatformOverride = platform;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        final input = await File(
          '${root.path}/input.mp4',
        ).writeAsBytes(List.filled(1000, 0));
        final output = await File(
          '${root.path}/encoded.mp4',
        ).writeAsBytes(List.filled(500, 0));
        final calls = <MethodCall>[];
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(compressorChannel, (call) async {
              calls.add(call);
              return switch (call.method) {
                'getMediaInfo' => {
                  'width': 1920,
                  'height': 1080,
                  'frameRate': 30.0,
                  'isHdr': true,
                },
                'getCompressionEstimate' => {'estimatedSizeBytes': 500},
                'startCompression' => jsonEncode({
                  'onSuccess': output.path,
                  'isHdr': outputIsHdr,
                  'usedFormat': outputIsHdr ? 'h265' : 'h264',
                }),
                _ => null,
              };
            });
        final adapter = VideoCompressorAdapter();
        final settings = CompressionSettings(videoBitrateMbps: bitrate);
        final estimate = await adapter.estimateCompressedSize([
          input.path,
        ], settings);
        expect(estimate.bytes, 500);
        expect(estimate.hdrPaths, {input.path});
        final result = await adapter.compress(
          input.path,
          'input.mp4',
          settings,
        );
        expect(result.success, isTrue);
        expect(result.sourceIsHdr, isTrue);
        expect(result.outputIsHdr, outputIsHdr);
        expect(
          result.usedCodec,
          outputIsHdr ? CompressionCodec.hevc : CompressionCodec.h264,
        );
        final compression = calls.singleWhere(
          (call) => call.method == 'startCompression',
        );
        expect(
          compression.arguments['hdrMode'],
          platform == TargetPlatform.iOS ? 'keep' : 'toSdr',
        );
        final expected = bitrate ?? 1.93536;
        for (final method in ['getCompressionEstimate', 'startCompression']) {
          final args =
              calls.singleWhere((call) => call.method == method).arguments
                  as Map;
          expect(args['videoBitrateInMbps'], closeTo(expected, 1e-9));
        }
      },
    );
  }

  test('writes distinct outputs for duplicate long Unicode names', () async {
    final input = await File('${root.path}/input.mp4').writeAsBytes([1, 2]);
    final encoded = File('${root.path}/encoded.mp4');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(compressorChannel, (call) async {
          if (call.method == 'getMediaInfo') {
            return {'width': 1920, 'height': 1080};
          }
          if (call.method == 'startCompression') {
            await encoded.writeAsBytes([1]);
            return jsonEncode({'onSuccess': encoded.path});
          }
          return null;
        });

    final adapter = VideoCompressorAdapter();
    final originalName = '${'🎬' * 62}.mp4';
    final first = await adapter.compress(
      input.path,
      originalName,
      const CompressionSettings(),
    );
    final second = await adapter.compress(
      input.path,
      originalName,
      const CompressionSettings(),
    );
    final firstFile = File(first.outputPath!);
    final secondFile = File(second.outputPath!);
    expect(
      utf8.encode(firstFile.uri.pathSegments.last).length,
      lessThanOrEqualTo(255),
    );
    expect(
      utf8.encode(secondFile.uri.pathSegments.last).length,
      lessThanOrEqualTo(255),
    );
    expect(secondFile.path, endsWith('_2.mp4'));
    expect(await firstFile.exists(), isTrue);
    expect(await secondFile.exists(), isTrue);
  });

  test('detects later HDR videos when an earlier estimate fails', () async {
    final first = await File('${root.path}/first.mp4').writeAsBytes([1]);
    final hdr = await File('${root.path}/hdr.mp4').writeAsBytes([2]);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(compressorChannel, (call) async {
          final input = (call.arguments as Map)['path'];
          return switch (call.method) {
            'getMediaInfo' => {
              'width': 1920,
              'height': 1080,
              'isHdr': input == hdr.path,
            },
            'getCompressionEstimate' => throw PlatformException(
              code: 'ESTIMATE_FAILED',
            ),
            _ => null,
          };
        });

    final estimate = await VideoCompressorAdapter().estimateCompressedSize([
      first.path,
      hdr.path,
    ], const CompressionSettings());
    expect(estimate.bytes, isNull);
    expect(estimate.hdrPaths, {hdr.path});
  });
}
