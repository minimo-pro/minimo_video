import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_video/l10n/app_localizations.dart';

void main() {
  test('placeholders and plurals resolve for every locale', () async {
    expect(S.supportedLocales, hasLength(13));
    expect(S.supportedLocales.first, const Locale('en'));

    const url = 'https://example.com/minimo';
    for (final locale in S.supportedLocales) {
      final strings = await S.delegate.load(locale);

      expect(strings.shareAppText(url), contains(url));
      expect(strings.shareAppText(url), isNot(contains('{url}')));
      expect(strings.changelogTitle('1.2.3'), contains('1.2.3'));
      expect(strings.shareStatisticsText(12, '3 MB', url), contains('12'));
      expect(strings.shareStatisticsText(12, '3 MB', url), contains('3 MB'));
      expect(strings.shareStatisticsText(12, '3 MB', url), contains(url));
      expect(strings.addPrefix('minimo_'), contains('minimo_'));
      expect(strings.addPrefixDescription('minimo_'), contains('minimo_'));
      expect(
        strings.saveVideosToAlbumDescription('Minimo'),
        contains('Minimo'),
      );
      expect(strings.compressionSpaceRequired('20', '4'), contains('20'));
      expect(strings.compressionSpaceRequired('20', '4'), contains('4'));
      expect(strings.youSavedSize('8 MB'), contains('8 MB'));
      expect(strings.savedVideosAndDeletedOriginals(2, 1), contains('2'));
      expect(strings.savedVideosAndDeletedOriginals(2, 1), contains('1'));
      expect(strings.savedButOriginalsNotDeleted('disk'), contains('disk'));
      expect(strings.savedWithWarnings('meta'), contains('meta'));
      expect(strings.videoProgress(1, 4), contains('1'));
      expect(strings.videoProgress(1, 4), contains('4'));
      expect(strings.videosCompressed(3, 5), contains('3'));
      expect(strings.videosCompressed(3, 5), contains('5'));

      for (final message in [
        strings.secondsRemaining(1),
        strings.secondsRemaining(2),
        strings.secondsRemaining(5),
        strings.minutesRemaining(1),
        strings.minutesRemaining(2),
        strings.saveVideos(1),
        strings.saveVideos(2),
        strings.savedVideosToGallery(1),
        strings.savedVideosToGallery(2),
      ]) {
        expect(message, isNot(contains('{')));
        expect(message, isNot(contains('plural')));
      }

      expect(strings.secondsRemaining(1), isNot(contains('2')));
      expect(strings.secondsRemaining(2), contains('2'));
      expect(strings.secondsRemaining(5), contains('5'));
      expect(strings.saveVideos(1), isNot(equals(strings.saveVideos(2))));
    }

    final english = await S.delegate.load(const Locale('en'));
    expect(english.secondsRemaining(1), 'about 1 second left');
    expect(english.secondsRemaining(5), 'about 5 seconds left');
    expect(english.minutesRemaining(1), 'about 1 minute left');
    expect(english.minutesRemaining(5), 'about 5 minutes left');
    expect(english.saveVideos(1), 'save 1 video');
    expect(english.saveVideos(2), 'save 2 videos');
    expect(english.savedVideosToGallery(1), 'saved 1 video to gallery');
    expect(english.savedVideosToGallery(2), 'saved 2 videos to gallery');
    expect(english.failedToShare, contains("couldn't"));
    expect(english.noSavingsHint, contains("won't"));
    expect(english.hevcFallbackNotice, contains("wasn't"));

    final dutch = await S.delegate.load(const Locale('nl'));
    expect(dutch.saveVideos(2), contains("video's"));
    expect(dutch.savedVideosToGallery(2), contains("video's"));
    expect(dutch.failedToShare, contains("video's"));

    final russian = await S.delegate.load(const Locale('ru'));
    expect(russian.secondsRemaining(1), contains('секунда'));
    expect(russian.secondsRemaining(2), contains('секунды'));
    expect(russian.secondsRemaining(5), contains('секунд'));
    expect(russian.secondsRemaining(21), contains('секунда'));
    expect(russian.minutesRemaining(1), contains('минута'));
    expect(russian.minutesRemaining(2), contains('минуты'));
    expect(russian.minutesRemaining(5), contains('минут'));

    final french = await S.delegate.load(const Locale('fr'));
    expect(french.secondsRemaining(1), contains('seconde'));
    expect(french.secondsRemaining(2), contains('secondes'));
  });
}
