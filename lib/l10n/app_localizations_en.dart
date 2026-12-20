// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SEn extends S {
  SEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'by khlebobul';

  @override
  String get skip => 'skip';

  @override
  String get next => 'next';

  @override
  String get getStarted => 'get started';

  @override
  String get onboardingPickTitle => 'pick videos';

  @override
  String get onboardingPickDescription =>
      'choose one or several videos. minimo works with local files and keeps the originals untouched';

  @override
  String get onboardingQualityTitle => 'choose what changes';

  @override
  String get onboardingQualityDescription =>
      'choose a quality preset or adjust resolution and audio manually';

  @override
  String get onboardingSaveTitle => 'private by default';

  @override
  String get onboardingSaveDescription =>
      'compression happens on your device. videos are not uploaded anywhere; save the smaller copy when you like the result';

  @override
  String get todo => 'TODO';

  @override
  String get about => 'about';

  @override
  String get aboutStory =>
      'minimo (video) was born from a simple frustration.\n\nthis project gives everyone a convenient and free way to compress videos directly on a mobile device, save storage and keep the moments that matter.';

  @override
  String get howCompressionWorksTitle => 'how video gets smaller';

  @override
  String get howCompressionWorksBody =>
      'minimo makes a new copy of your video and stores it more efficiently. it can lower the bitrate, reduce the picture size, or remove audio if you choose that.\n\nlower bitrate means the video keeps fewer tiny details that are hard to notice. lower resolution means each frame has fewer pixels. both reduce file size.\n\nyour original video stays untouched, and compression happens on your device.';

  @override
  String get openSourceNote =>
      'minimo (video) is open source. explore the code, follow the project or get in touch';

  @override
  String get rateTheApp => 'rate the app';

  @override
  String get shareWithFriends => 'share with friends';

  @override
  String get reportBug => 'report a bug';

  @override
  String get bugReportBody =>
      'Please describe what happened and how to reproduce it.';

  @override
  String shareAppText(String url) {
    return 'try minimo (video) — a simple app for making videos smaller on your phone: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'what\'s new in $version';
  }

  @override
  String get changelogSubtitle => 'changes from updates you have not seen yet';

  @override
  String get changelogDone => 'got it';

  @override
  String get projectWebsite => 'project website';

  @override
  String get githubRepository => 'github repository';

  @override
  String get githubStarPrompt => 'Support minimo with a star on GitHub?';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'my website';

  @override
  String get myOtherApps => 'my other apps';

  @override
  String get emailCopied => 'email copied';

  @override
  String get settings => 'settings';

  @override
  String get statistics => 'statistics';

  @override
  String get videosCompressedStat => 'videos compressed';

  @override
  String get spaceSavedStat => 'space saved';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'My results with minimo (video) 🎬\nVideos compressed: $count\nSpace saved: $size\n\nTry minimo and free up space on your phone: $url';
  }

  @override
  String get failedToShareStatistics =>
      'couldn\'t share the statistics. try again';

  @override
  String get statisticsSinceVersion =>
      'statistics may be incomplete: stored locally and collected only since version 1.0.8.';

  @override
  String addPrefix(String prefix) {
    return 'add \"$prefix\" prefix';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'adds \"$prefix\" before the original file name. disabling keeps the original file name';
  }

  @override
  String get showOverheatWarning => 'show overheat warning';

  @override
  String get showOverheatWarningDescription =>
      'shows a small banner during compression when the device may slow down';

  @override
  String get saveVideosToAlbum => 'save videos to album';

  @override
  String saveVideosToAlbumDescription(String album) {
    return 'saves compressed videos to the $album album instead of recently saved';
  }

  @override
  String get saveOptionsTitle => 'how to save';

  @override
  String get saveAsNew => 'save as new';

  @override
  String get saveAsNewDescription =>
      'keep the original and save a new gallery video';

  @override
  String get saveBesideOriginal => 'save beside original';

  @override
  String get saveBesideOriginalDescription =>
      'keep the original and copy its gallery date and metadata';

  @override
  String get replaceOriginal => 'replace original';

  @override
  String get replaceOriginalDescription =>
      'keeps the original video\'s date and supported metadata. Photos asks before deleting the original';

  @override
  String get preventScreenSleep => 'keep screen awake';

  @override
  String get preventScreenSleepDescription =>
      'prevents the screen from sleeping while videos are loading or compressing';

  @override
  String get clearCache => 'clear cache';

  @override
  String get clearCacheDescription =>
      'removes temporary app files. videos saved to your gallery remain untouched';

  @override
  String get holdToClearCache => 'hold the button to clear cache';

  @override
  String get cacheCleared => 'cache cleared';

  @override
  String get cacheClearFailed => 'failed to clear cache';

  @override
  String get language => 'language';

  @override
  String get languageDescription => 'select the language for the app';

  @override
  String get darkTheme => 'dark theme';

  @override
  String get darkThemeDescription => 'use the dark appearance';

  @override
  String get system => 'system';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'compression can slow down if your device gets hot';

  @override
  String get iosBackgroundCompressionWarning =>
      'keep minimo open during compression. if you leave, the current video restarts when you return';

  @override
  String get targetSize => 'target size';

  @override
  String get perVideo => 'limit per video';

  @override
  String skipWithinLimit(int count, int total) {
    return 'we’ll skip $count of $total videos already within the limit.';
  }

  @override
  String get allWithinLimit =>
      'all videos are already within the limit. enter a smaller size to compress them.';

  @override
  String get smallerTarget => 'enter a smaller size';

  @override
  String get targetUnreachable =>
      'couldn’t fit this video within the limit. try a larger size.';

  @override
  String get positiveTarget => 'enter a positive size';

  @override
  String get quality => 'quality';

  @override
  String get resolution => 'resolution';

  @override
  String get high => 'high';

  @override
  String get good => 'good';

  @override
  String get medium => 'medium';

  @override
  String get low => 'low';

  @override
  String get small => 'small';

  @override
  String get resolutionDescription =>
      'reduce dimensions for the biggest size savings';

  @override
  String get videoBitrate => 'video bitrate';

  @override
  String get videoBitrateDescription =>
      'set a target bitrate or let the quality preset choose it';

  @override
  String get automatic => 'auto';

  @override
  String get frameRate => 'frame rate';

  @override
  String get frameRateDescription =>
      'limit output frames per second; higher source rates are left unchanged';

  @override
  String get codec => 'codec';

  @override
  String get codecDescription =>
      'H.264 works everywhere; HEVC can be smaller but may fall back to H.264';

  @override
  String get audio => 'audio';

  @override
  String get audioDescription =>
      'keep the original audio or remove it to save more space';

  @override
  String get stereo => 'stereo';

  @override
  String get noAudio => 'no audio';

  @override
  String get original => 'original';

  @override
  String get compressed => 'compressed';

  @override
  String get simpleOptions => 'simple';

  @override
  String get advancedOptions => 'advanced';

  @override
  String get balanced => 'balanced';

  @override
  String get qualityPresetDescription => 'keep the most detail';

  @override
  String get balancedPresetDescription => 'smaller file with a balanced look';

  @override
  String get smallerPresetDescription => 'make the smallest file';

  @override
  String get onDeviceOpenSource => 'on device • open source';

  @override
  String get keepsOriginalWhenSavingsLow =>
      'keeps the original if it saves less than 10%';

  @override
  String get bitrateReducedDescription =>
      'bitrate will be reduced to save space';

  @override
  String get resolutionReducedHdDescription =>
      'resolution will be reduced to hd';

  @override
  String get resolutionReducedSdDescription =>
      'resolution will be reduced to sd';

  @override
  String get better => 'better';

  @override
  String get smaller => 'smaller';

  @override
  String get noSavingsHint => 'try another mode — this won\'t make it smaller';

  @override
  String get compress => 'compress';

  @override
  String get compressing => 'compressing...';

  @override
  String get cancel => 'cancel';

  @override
  String get holdToCancelCompression => 'hold the button to cancel compression';

  @override
  String get compressionCancelled => 'compression cancelled';

  @override
  String get unsavedResultsTitle => 'videos not saved';

  @override
  String get unsavedResultsMessage =>
      'leave without saving the compressed videos?';

  @override
  String get leaveWithoutSaving => 'leave without saving';

  @override
  String get stay => 'stay';

  @override
  String get loadingExitTitle => 'videos are still loading';

  @override
  String get loadingExitMessage =>
      'leave while the selected videos are still loading?';

  @override
  String get leave => 'leave';

  @override
  String get estimatingTimeRemaining => 'estimating time remaining...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'about $count seconds left',
      one: 'about 1 second left',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'about $count minutes left',
      one: 'about 1 minute left',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'from gallery';

  @override
  String get pickFromFiles => 'from files';

  @override
  String get loadingVideos => 'importing videos...';

  @override
  String get loadingManyVideosHint =>
      'downloading from cloud storage or copying large files may take longer';

  @override
  String get keepHdrHint =>
      'HDR videos use HEVC to keep HDR when supported. Otherwise, they convert to SDR.';

  @override
  String get hdrToSdrHint =>
      'HDR video will be converted to SDR — colours may change slightly';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => 'choose a video file';

  @override
  String get compressionComplete => 'compression complete';

  @override
  String get compressionCompleted => 'compression completed';

  @override
  String get compressionFailed => 'compression failed';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return 'not enough space. about $needed MB needed, $available MB available.';
  }

  @override
  String get compressionUnsupported => 'unsupported video format or codec.';

  @override
  String get compressionUnreadable => 'couldn’t read this video.';

  @override
  String get compressionFailedDescription =>
      'we couldn\'t compress this video. try again or choose another one.';

  @override
  String get alreadyOptimized => 'already optimized';

  @override
  String get alreadyOptimizedDescription =>
      'this video is already small. try lower quality or choose another one.';

  @override
  String get tryAgain => 'try again';

  @override
  String youSavedSize(String size) {
    return 'you saved $size';
  }

  @override
  String get share => 'share';

  @override
  String get shareOrSave => 'share or save to…';

  @override
  String get compareVideos => 'compare';

  @override
  String get originalVideo => 'before';

  @override
  String get compressedVideo => 'after';

  @override
  String get hevcFallbackNotice =>
      'HEVC wasn\'t available, so this video was saved as H.264';

  @override
  String get videoPreviewUnavailable => 'preview unavailable';

  @override
  String get save => 'save';

  @override
  String get saved => 'saved';

  @override
  String get holdToDeleteOriginals => 'hold the button to delete originals';

  @override
  String get failedToShare => 'couldn\'t share the videos. try again';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return 'saved $saved video(s) and deleted $deleted original(s)';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'videos saved, but some originals could not be deleted: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'videos saved with some issues: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'some gallery metadata could not be copied';

  @override
  String get originalDeletionFailed => 'some originals could not be deleted';

  @override
  String get waiting => 'waiting';

  @override
  String get failed => 'failed';

  @override
  String videoProgress(int current, int total) {
    return 'video $current of $total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '$completed of $total videos compressed';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'save $count videos',
      one: 'save 1 video',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'saved $count videos to gallery',
      one: 'saved 1 video to gallery',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => 'couldn\'t save the videos. try again';

  @override
  String get photoAppPromptTitle => 'compress photos too?';

  @override
  String get photoAppDescription => 'make photos smaller, right on your phone';
}
