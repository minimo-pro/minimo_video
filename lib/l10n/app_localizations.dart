import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of S
/// returned by `S.of(context)`.
///
/// Applications need to include `S.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: S.localizationsDelegates,
///   supportedLocales: S.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the S.supportedLocales
/// property.
abstract class S {
  S(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static S of(BuildContext context) {
    return Localizations.of<S>(context, S)!;
  }

  static const LocalizationsDelegate<S> delegate = _SDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('de'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('zh'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'minimo (video)'**
  String get appName;

  /// No description provided for @madeByKhlebobul.
  ///
  /// In en, this message translates to:
  /// **'by khlebobul'**
  String get madeByKhlebobul;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'get started'**
  String get getStarted;

  /// No description provided for @onboardingPickTitle.
  ///
  /// In en, this message translates to:
  /// **'pick videos'**
  String get onboardingPickTitle;

  /// No description provided for @onboardingPickDescription.
  ///
  /// In en, this message translates to:
  /// **'choose one or several videos. minimo works with local files and keeps the originals untouched'**
  String get onboardingPickDescription;

  /// No description provided for @onboardingQualityTitle.
  ///
  /// In en, this message translates to:
  /// **'choose what changes'**
  String get onboardingQualityTitle;

  /// No description provided for @onboardingQualityDescription.
  ///
  /// In en, this message translates to:
  /// **'choose a quality preset or adjust resolution and audio manually'**
  String get onboardingQualityDescription;

  /// No description provided for @onboardingSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'private by default'**
  String get onboardingSaveTitle;

  /// No description provided for @onboardingSaveDescription.
  ///
  /// In en, this message translates to:
  /// **'compression happens on your device. videos are not uploaded anywhere; save the smaller copy when you like the result'**
  String get onboardingSaveDescription;

  /// No description provided for @todo.
  ///
  /// In en, this message translates to:
  /// **'TODO'**
  String get todo;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'about'**
  String get about;

  /// No description provided for @aboutStory.
  ///
  /// In en, this message translates to:
  /// **'minimo (video) was born from a simple frustration.\n\nthis project gives everyone a convenient and free way to compress videos directly on a mobile device, save storage and keep the moments that matter.'**
  String get aboutStory;

  /// No description provided for @howCompressionWorksTitle.
  ///
  /// In en, this message translates to:
  /// **'how video gets smaller'**
  String get howCompressionWorksTitle;

  /// No description provided for @howCompressionWorksBody.
  ///
  /// In en, this message translates to:
  /// **'minimo makes a new copy of your video and stores it more efficiently. it can lower the bitrate, reduce the picture size, or remove audio if you choose that.\n\nlower bitrate means the video keeps fewer tiny details that are hard to notice. lower resolution means each frame has fewer pixels. both reduce file size.\n\nyour original video stays untouched, and compression happens on your device.'**
  String get howCompressionWorksBody;

  /// No description provided for @openSourceNote.
  ///
  /// In en, this message translates to:
  /// **'minimo (video) is open source. explore the code, follow the project or get in touch'**
  String get openSourceNote;

  /// No description provided for @rateTheApp.
  ///
  /// In en, this message translates to:
  /// **'rate the app'**
  String get rateTheApp;

  /// No description provided for @shareWithFriends.
  ///
  /// In en, this message translates to:
  /// **'share with friends'**
  String get shareWithFriends;

  /// No description provided for @reportBug.
  ///
  /// In en, this message translates to:
  /// **'report a bug'**
  String get reportBug;

  /// No description provided for @bugReportBody.
  ///
  /// In en, this message translates to:
  /// **'Please describe what happened and how to reproduce it.'**
  String get bugReportBody;

  /// No description provided for @shareAppText.
  ///
  /// In en, this message translates to:
  /// **'try minimo (video) — a simple app for making videos smaller on your phone: {url}'**
  String shareAppText(String url);

  /// No description provided for @changelogTitle.
  ///
  /// In en, this message translates to:
  /// **'what\'s new in {version}'**
  String changelogTitle(String version);

  /// No description provided for @changelogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'changes from updates you have not seen yet'**
  String get changelogSubtitle;

  /// No description provided for @changelogDone.
  ///
  /// In en, this message translates to:
  /// **'got it'**
  String get changelogDone;

  /// No description provided for @projectWebsite.
  ///
  /// In en, this message translates to:
  /// **'project website'**
  String get projectWebsite;

  /// No description provided for @githubRepository.
  ///
  /// In en, this message translates to:
  /// **'github repository'**
  String get githubRepository;

  /// No description provided for @githubStarPrompt.
  ///
  /// In en, this message translates to:
  /// **'Support minimo with a star on GitHub?'**
  String get githubStarPrompt;

  /// No description provided for @xTwitter.
  ///
  /// In en, this message translates to:
  /// **'x (twitter)'**
  String get xTwitter;

  /// No description provided for @myWebsite.
  ///
  /// In en, this message translates to:
  /// **'my website'**
  String get myWebsite;

  /// No description provided for @myOtherApps.
  ///
  /// In en, this message translates to:
  /// **'my other apps'**
  String get myOtherApps;

  /// No description provided for @emailCopied.
  ///
  /// In en, this message translates to:
  /// **'email copied'**
  String get emailCopied;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'settings'**
  String get settings;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'statistics'**
  String get statistics;

  /// No description provided for @videosCompressedStat.
  ///
  /// In en, this message translates to:
  /// **'videos compressed'**
  String get videosCompressedStat;

  /// No description provided for @spaceSavedStat.
  ///
  /// In en, this message translates to:
  /// **'space saved'**
  String get spaceSavedStat;

  /// No description provided for @shareStatisticsText.
  ///
  /// In en, this message translates to:
  /// **'My results with minimo (video) 🎬\nVideos compressed: {count}\nSpace saved: {size}\n\nTry minimo and free up space on your phone: {url}'**
  String shareStatisticsText(int count, String size, String url);

  /// No description provided for @failedToShareStatistics.
  ///
  /// In en, this message translates to:
  /// **'couldn\'t share the statistics. try again'**
  String get failedToShareStatistics;

  /// No description provided for @statisticsSinceVersion.
  ///
  /// In en, this message translates to:
  /// **'statistics may be incomplete: stored locally and collected only since version 1.0.8.'**
  String get statisticsSinceVersion;

  /// No description provided for @addPrefix.
  ///
  /// In en, this message translates to:
  /// **'add \"{prefix}\" prefix'**
  String addPrefix(String prefix);

  /// No description provided for @addPrefixDescription.
  ///
  /// In en, this message translates to:
  /// **'adds \"{prefix}\" before the original file name. disabling keeps the original file name'**
  String addPrefixDescription(String prefix);

  /// No description provided for @showOverheatWarning.
  ///
  /// In en, this message translates to:
  /// **'show overheat warning'**
  String get showOverheatWarning;

  /// No description provided for @showOverheatWarningDescription.
  ///
  /// In en, this message translates to:
  /// **'shows a small banner during compression when the device may slow down'**
  String get showOverheatWarningDescription;

  /// No description provided for @saveVideosToAlbum.
  ///
  /// In en, this message translates to:
  /// **'save videos to album'**
  String get saveVideosToAlbum;

  /// No description provided for @saveVideosToAlbumDescription.
  ///
  /// In en, this message translates to:
  /// **'saves compressed videos to the {album} album instead of recently saved'**
  String saveVideosToAlbumDescription(String album);

  /// No description provided for @saveOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'how to save'**
  String get saveOptionsTitle;

  /// No description provided for @saveAsNew.
  ///
  /// In en, this message translates to:
  /// **'save as new'**
  String get saveAsNew;

  /// No description provided for @saveAsNewDescription.
  ///
  /// In en, this message translates to:
  /// **'keep the original and save a new gallery video'**
  String get saveAsNewDescription;

  /// No description provided for @saveBesideOriginal.
  ///
  /// In en, this message translates to:
  /// **'save beside original'**
  String get saveBesideOriginal;

  /// No description provided for @saveBesideOriginalDescription.
  ///
  /// In en, this message translates to:
  /// **'keep the original and copy its gallery date and metadata'**
  String get saveBesideOriginalDescription;

  /// No description provided for @replaceOriginal.
  ///
  /// In en, this message translates to:
  /// **'replace original'**
  String get replaceOriginal;

  /// No description provided for @replaceOriginalDescription.
  ///
  /// In en, this message translates to:
  /// **'keeps the original video\'s date and supported metadata. Photos asks before deleting the original'**
  String get replaceOriginalDescription;

  /// No description provided for @preventScreenSleep.
  ///
  /// In en, this message translates to:
  /// **'keep screen awake'**
  String get preventScreenSleep;

  /// No description provided for @preventScreenSleepDescription.
  ///
  /// In en, this message translates to:
  /// **'prevents the screen from sleeping while videos are loading or compressing'**
  String get preventScreenSleepDescription;

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'clear cache'**
  String get clearCache;

  /// No description provided for @clearCacheDescription.
  ///
  /// In en, this message translates to:
  /// **'removes temporary app files. videos saved to your gallery remain untouched'**
  String get clearCacheDescription;

  /// No description provided for @holdToClearCache.
  ///
  /// In en, this message translates to:
  /// **'hold the button to clear cache'**
  String get holdToClearCache;

  /// No description provided for @cacheCleared.
  ///
  /// In en, this message translates to:
  /// **'cache cleared'**
  String get cacheCleared;

  /// No description provided for @cacheClearFailed.
  ///
  /// In en, this message translates to:
  /// **'failed to clear cache'**
  String get cacheClearFailed;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'language'**
  String get language;

  /// No description provided for @languageDescription.
  ///
  /// In en, this message translates to:
  /// **'select the language for the app'**
  String get languageDescription;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'dark theme'**
  String get darkTheme;

  /// No description provided for @darkThemeDescription.
  ///
  /// In en, this message translates to:
  /// **'use the dark appearance'**
  String get darkThemeDescription;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'system'**
  String get system;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'english'**
  String get english;

  /// No description provided for @russian.
  ///
  /// In en, this message translates to:
  /// **'русский'**
  String get russian;

  /// No description provided for @overheatWarning.
  ///
  /// In en, this message translates to:
  /// **'compression can slow down if your device gets hot'**
  String get overheatWarning;

  /// No description provided for @iosBackgroundCompressionWarning.
  ///
  /// In en, this message translates to:
  /// **'keep minimo open during compression. if you leave, the current video restarts when you return'**
  String get iosBackgroundCompressionWarning;

  /// No description provided for @targetSize.
  ///
  /// In en, this message translates to:
  /// **'target size'**
  String get targetSize;

  /// No description provided for @perVideo.
  ///
  /// In en, this message translates to:
  /// **'limit per video'**
  String get perVideo;

  /// No description provided for @skipWithinLimit.
  ///
  /// In en, this message translates to:
  /// **'we’ll skip {count} of {total} videos already within the limit.'**
  String skipWithinLimit(int count, int total);

  /// No description provided for @allWithinLimit.
  ///
  /// In en, this message translates to:
  /// **'all videos are already within the limit. enter a smaller size to compress them.'**
  String get allWithinLimit;

  /// No description provided for @smallerTarget.
  ///
  /// In en, this message translates to:
  /// **'enter a smaller size'**
  String get smallerTarget;

  /// No description provided for @targetUnreachable.
  ///
  /// In en, this message translates to:
  /// **'couldn’t fit this video within the limit. try a larger size.'**
  String get targetUnreachable;

  /// No description provided for @positiveTarget.
  ///
  /// In en, this message translates to:
  /// **'enter a positive size'**
  String get positiveTarget;

  /// No description provided for @quality.
  ///
  /// In en, this message translates to:
  /// **'quality'**
  String get quality;

  /// No description provided for @resolution.
  ///
  /// In en, this message translates to:
  /// **'resolution'**
  String get resolution;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'high'**
  String get high;

  /// No description provided for @good.
  ///
  /// In en, this message translates to:
  /// **'good'**
  String get good;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'medium'**
  String get medium;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'low'**
  String get low;

  /// No description provided for @small.
  ///
  /// In en, this message translates to:
  /// **'small'**
  String get small;

  /// No description provided for @resolutionDescription.
  ///
  /// In en, this message translates to:
  /// **'reduce dimensions for the biggest size savings'**
  String get resolutionDescription;

  /// No description provided for @videoBitrate.
  ///
  /// In en, this message translates to:
  /// **'video bitrate'**
  String get videoBitrate;

  /// No description provided for @videoBitrateDescription.
  ///
  /// In en, this message translates to:
  /// **'set a target bitrate or let the quality preset choose it'**
  String get videoBitrateDescription;

  /// No description provided for @automatic.
  ///
  /// In en, this message translates to:
  /// **'auto'**
  String get automatic;

  /// No description provided for @frameRate.
  ///
  /// In en, this message translates to:
  /// **'frame rate'**
  String get frameRate;

  /// No description provided for @frameRateDescription.
  ///
  /// In en, this message translates to:
  /// **'limit output frames per second; higher source rates are left unchanged'**
  String get frameRateDescription;

  /// No description provided for @codec.
  ///
  /// In en, this message translates to:
  /// **'codec'**
  String get codec;

  /// No description provided for @codecDescription.
  ///
  /// In en, this message translates to:
  /// **'H.264 works everywhere; HEVC can be smaller but may fall back to H.264'**
  String get codecDescription;

  /// No description provided for @audio.
  ///
  /// In en, this message translates to:
  /// **'audio'**
  String get audio;

  /// No description provided for @audioDescription.
  ///
  /// In en, this message translates to:
  /// **'keep the original audio or remove it to save more space'**
  String get audioDescription;

  /// No description provided for @stereo.
  ///
  /// In en, this message translates to:
  /// **'stereo'**
  String get stereo;

  /// No description provided for @noAudio.
  ///
  /// In en, this message translates to:
  /// **'no audio'**
  String get noAudio;

  /// No description provided for @original.
  ///
  /// In en, this message translates to:
  /// **'original'**
  String get original;

  /// No description provided for @compressed.
  ///
  /// In en, this message translates to:
  /// **'compressed'**
  String get compressed;

  /// No description provided for @simpleOptions.
  ///
  /// In en, this message translates to:
  /// **'simple'**
  String get simpleOptions;

  /// No description provided for @advancedOptions.
  ///
  /// In en, this message translates to:
  /// **'advanced'**
  String get advancedOptions;

  /// No description provided for @balanced.
  ///
  /// In en, this message translates to:
  /// **'balanced'**
  String get balanced;

  /// No description provided for @qualityPresetDescription.
  ///
  /// In en, this message translates to:
  /// **'keep the most detail'**
  String get qualityPresetDescription;

  /// No description provided for @balancedPresetDescription.
  ///
  /// In en, this message translates to:
  /// **'smaller file with a balanced look'**
  String get balancedPresetDescription;

  /// No description provided for @smallerPresetDescription.
  ///
  /// In en, this message translates to:
  /// **'make the smallest file'**
  String get smallerPresetDescription;

  /// No description provided for @onDeviceOpenSource.
  ///
  /// In en, this message translates to:
  /// **'on device • open source'**
  String get onDeviceOpenSource;

  /// No description provided for @keepsOriginalWhenSavingsLow.
  ///
  /// In en, this message translates to:
  /// **'keeps the original if it saves less than 10%'**
  String get keepsOriginalWhenSavingsLow;

  /// No description provided for @bitrateReducedDescription.
  ///
  /// In en, this message translates to:
  /// **'bitrate will be reduced to save space'**
  String get bitrateReducedDescription;

  /// No description provided for @resolutionReducedHdDescription.
  ///
  /// In en, this message translates to:
  /// **'resolution will be reduced to hd'**
  String get resolutionReducedHdDescription;

  /// No description provided for @resolutionReducedSdDescription.
  ///
  /// In en, this message translates to:
  /// **'resolution will be reduced to sd'**
  String get resolutionReducedSdDescription;

  /// No description provided for @better.
  ///
  /// In en, this message translates to:
  /// **'better'**
  String get better;

  /// No description provided for @smaller.
  ///
  /// In en, this message translates to:
  /// **'smaller'**
  String get smaller;

  /// No description provided for @noSavingsHint.
  ///
  /// In en, this message translates to:
  /// **'try another mode — this won\'t make it smaller'**
  String get noSavingsHint;

  /// No description provided for @compress.
  ///
  /// In en, this message translates to:
  /// **'compress'**
  String get compress;

  /// No description provided for @compressing.
  ///
  /// In en, this message translates to:
  /// **'compressing...'**
  String get compressing;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'cancel'**
  String get cancel;

  /// No description provided for @holdToCancelCompression.
  ///
  /// In en, this message translates to:
  /// **'hold the button to cancel compression'**
  String get holdToCancelCompression;

  /// No description provided for @compressionCancelled.
  ///
  /// In en, this message translates to:
  /// **'compression cancelled'**
  String get compressionCancelled;

  /// No description provided for @unsavedResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'videos not saved'**
  String get unsavedResultsTitle;

  /// No description provided for @unsavedResultsMessage.
  ///
  /// In en, this message translates to:
  /// **'leave without saving the compressed videos?'**
  String get unsavedResultsMessage;

  /// No description provided for @leaveWithoutSaving.
  ///
  /// In en, this message translates to:
  /// **'leave without saving'**
  String get leaveWithoutSaving;

  /// No description provided for @stay.
  ///
  /// In en, this message translates to:
  /// **'stay'**
  String get stay;

  /// No description provided for @loadingExitTitle.
  ///
  /// In en, this message translates to:
  /// **'videos are still loading'**
  String get loadingExitTitle;

  /// No description provided for @loadingExitMessage.
  ///
  /// In en, this message translates to:
  /// **'leave while the selected videos are still loading?'**
  String get loadingExitMessage;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'leave'**
  String get leave;

  /// No description provided for @estimatingTimeRemaining.
  ///
  /// In en, this message translates to:
  /// **'estimating time remaining...'**
  String get estimatingTimeRemaining;

  /// No description provided for @secondsRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{about 1 second left} other{about {count} seconds left}}'**
  String secondsRemaining(int count);

  /// No description provided for @minutesRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{about 1 minute left} other{about {count} minutes left}}'**
  String minutesRemaining(int count);

  /// No description provided for @pickFromGallery.
  ///
  /// In en, this message translates to:
  /// **'from gallery'**
  String get pickFromGallery;

  /// No description provided for @pickFromFiles.
  ///
  /// In en, this message translates to:
  /// **'from files'**
  String get pickFromFiles;

  /// No description provided for @loadingVideos.
  ///
  /// In en, this message translates to:
  /// **'importing videos...'**
  String get loadingVideos;

  /// No description provided for @loadingManyVideosHint.
  ///
  /// In en, this message translates to:
  /// **'downloading from cloud storage or copying large files may take longer'**
  String get loadingManyVideosHint;

  /// No description provided for @keepHdrHint.
  ///
  /// In en, this message translates to:
  /// **'HDR videos use HEVC to keep HDR when supported. Otherwise, they convert to SDR.'**
  String get keepHdrHint;

  /// No description provided for @hdrToSdrHint.
  ///
  /// In en, this message translates to:
  /// **'HDR video will be converted to SDR — colours may change slightly'**
  String get hdrToSdrHint;

  /// No description provided for @hdrToSdrLabel.
  ///
  /// In en, this message translates to:
  /// **'HDR → SDR'**
  String get hdrToSdrLabel;

  /// No description provided for @failedToPickVideos.
  ///
  /// In en, this message translates to:
  /// **'choose a video file'**
  String get failedToPickVideos;

  /// No description provided for @compressionComplete.
  ///
  /// In en, this message translates to:
  /// **'compression complete'**
  String get compressionComplete;

  /// No description provided for @compressionCompleted.
  ///
  /// In en, this message translates to:
  /// **'compression completed'**
  String get compressionCompleted;

  /// No description provided for @compressionFailed.
  ///
  /// In en, this message translates to:
  /// **'compression failed'**
  String get compressionFailed;

  /// No description provided for @compressionSpaceRequired.
  ///
  /// In en, this message translates to:
  /// **'not enough space. about {needed} MB needed, {available} MB available.'**
  String compressionSpaceRequired(String needed, String available);

  /// No description provided for @compressionUnsupported.
  ///
  /// In en, this message translates to:
  /// **'unsupported video format or codec.'**
  String get compressionUnsupported;

  /// No description provided for @compressionUnreadable.
  ///
  /// In en, this message translates to:
  /// **'couldn’t read this video.'**
  String get compressionUnreadable;

  /// No description provided for @compressionFailedDescription.
  ///
  /// In en, this message translates to:
  /// **'we couldn\'t compress this video. try again or choose another one.'**
  String get compressionFailedDescription;

  /// No description provided for @alreadyOptimized.
  ///
  /// In en, this message translates to:
  /// **'already optimized'**
  String get alreadyOptimized;

  /// No description provided for @alreadyOptimizedDescription.
  ///
  /// In en, this message translates to:
  /// **'this video is already small. try lower quality or choose another one.'**
  String get alreadyOptimizedDescription;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'try again'**
  String get tryAgain;

  /// No description provided for @youSavedSize.
  ///
  /// In en, this message translates to:
  /// **'you saved {size}'**
  String youSavedSize(String size);

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'share'**
  String get share;

  /// No description provided for @shareOrSave.
  ///
  /// In en, this message translates to:
  /// **'share or save to…'**
  String get shareOrSave;

  /// No description provided for @compareVideos.
  ///
  /// In en, this message translates to:
  /// **'compare'**
  String get compareVideos;

  /// No description provided for @originalVideo.
  ///
  /// In en, this message translates to:
  /// **'before'**
  String get originalVideo;

  /// No description provided for @compressedVideo.
  ///
  /// In en, this message translates to:
  /// **'after'**
  String get compressedVideo;

  /// No description provided for @hevcFallbackNotice.
  ///
  /// In en, this message translates to:
  /// **'HEVC wasn\'t available, so this video was saved as H.264'**
  String get hevcFallbackNotice;

  /// No description provided for @videoPreviewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'preview unavailable'**
  String get videoPreviewUnavailable;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'save'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'saved'**
  String get saved;

  /// No description provided for @holdToDeleteOriginals.
  ///
  /// In en, this message translates to:
  /// **'hold the button to delete originals'**
  String get holdToDeleteOriginals;

  /// No description provided for @failedToShare.
  ///
  /// In en, this message translates to:
  /// **'couldn\'t share the videos. try again'**
  String get failedToShare;

  /// No description provided for @savedVideosAndDeletedOriginals.
  ///
  /// In en, this message translates to:
  /// **'saved {saved} video(s) and deleted {deleted} original(s)'**
  String savedVideosAndDeletedOriginals(int saved, int deleted);

  /// No description provided for @savedButOriginalsNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'videos saved, but some originals could not be deleted: {error}'**
  String savedButOriginalsNotDeleted(String error);

  /// No description provided for @savedWithWarnings.
  ///
  /// In en, this message translates to:
  /// **'videos saved with some issues: {error}'**
  String savedWithWarnings(String error);

  /// No description provided for @metadataPreservationIncomplete.
  ///
  /// In en, this message translates to:
  /// **'some gallery metadata could not be copied'**
  String get metadataPreservationIncomplete;

  /// No description provided for @originalDeletionFailed.
  ///
  /// In en, this message translates to:
  /// **'some originals could not be deleted'**
  String get originalDeletionFailed;

  /// No description provided for @waiting.
  ///
  /// In en, this message translates to:
  /// **'waiting'**
  String get waiting;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'failed'**
  String get failed;

  /// No description provided for @videoProgress.
  ///
  /// In en, this message translates to:
  /// **'video {current} of {total}'**
  String videoProgress(int current, int total);

  /// No description provided for @videosCompressed.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} videos compressed'**
  String videosCompressed(int completed, int total);

  /// No description provided for @saveVideos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{save 1 video} other{save {count} videos}}'**
  String saveVideos(int count);

  /// No description provided for @savedVideosToGallery.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{saved 1 video to gallery} other{saved {count} videos to gallery}}'**
  String savedVideosToGallery(int count);

  /// No description provided for @failedToSave.
  ///
  /// In en, this message translates to:
  /// **'couldn\'t save the videos. try again'**
  String get failedToSave;

  /// No description provided for @photoAppPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'compress photos too?'**
  String get photoAppPromptTitle;

  /// No description provided for @photoAppDescription.
  ///
  /// In en, this message translates to:
  /// **'make photos smaller, right on your phone'**
  String get photoAppDescription;
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return SynchronousFuture<S>(lookupS(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'it',
    'ja',
    'ko',
    'nl',
    'pt',
    'ru',
    'tr',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_SDelegate old) => false;
}

S lookupS(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return SDe();
    case 'en':
      return SEn();
    case 'es':
      return SEs();
    case 'fr':
      return SFr();
    case 'hi':
      return SHi();
    case 'it':
      return SIt();
    case 'ja':
      return SJa();
    case 'ko':
      return SKo();
    case 'nl':
      return SNl();
    case 'pt':
      return SPt();
    case 'ru':
      return SRu();
    case 'tr':
      return STr();
    case 'zh':
      return SZh();
  }

  throw FlutterError(
    'S.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
