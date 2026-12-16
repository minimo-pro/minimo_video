// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(prefix) => "add \"${prefix}\" prefix";

  static String m1(prefix) =>
      "adds \"${prefix}\" before the original file name. disabling keeps the original file name";

  static String m2(version) => "what\'s new in ${version}";

  static String m3(needed, available) =>
      "not enough space. about ${needed} MB needed, ${available} MB available.";

  static String m4(count) =>
      "${Intl.plural(count, one: 'about 1 minute left', other: 'about ${count} minutes left')}";

  static String m5(count) =>
      "${Intl.plural(count, one: 'save 1 video', other: 'save ${count} videos')}";

  static String m6(album) =>
      "saves compressed videos to the ${album} album instead of recently saved";

  static String m7(error) =>
      "videos saved, but some originals could not be deleted: ${error}";

  static String m8(saved, deleted) =>
      "saved ${saved} video(s) and deleted ${deleted} original(s)";

  static String m9(count) =>
      "${Intl.plural(count, one: 'saved 1 video to gallery', other: 'saved ${count} videos to gallery')}";

  static String m10(error) => "videos saved with some issues: ${error}";

  static String m11(count) =>
      "${Intl.plural(count, one: 'about 1 second left', other: 'about ${count} seconds left')}";

  static String m12(url) =>
      "try minimo (video) — a simple app for making videos smaller on your phone: ${url}";

  static String m13(count, size, url) =>
      "My results with minimo (video) 🎬\nVideos compressed: ${count}\nSpace saved: ${size}\n\nTry minimo and free up space on your phone: ${url}";

  static String m14(current, total) => "video ${current} of ${total}";

  static String m15(completed, total) =>
      "${completed} of ${total} videos compressed";

  static String m16(size) => "you saved ${size}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("about"),
    "aboutStory": MessageLookupByLibrary.simpleMessage(
      "minimo (video) was born from a simple frustration.\n\nthis project gives everyone a convenient and free way to compress videos directly on a mobile device, save storage and keep the moments that matter.",
    ),
    "addPrefix": m0,
    "addPrefixDescription": m1,
    "advancedOptions": MessageLookupByLibrary.simpleMessage("advanced"),
    "alreadyOptimized": MessageLookupByLibrary.simpleMessage(
      "already optimized",
    ),
    "alreadyOptimizedDescription": MessageLookupByLibrary.simpleMessage(
      "this video is already small. try lower quality or choose another one.",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("minimo (video)"),
    "audio": MessageLookupByLibrary.simpleMessage("audio"),
    "audioDescription": MessageLookupByLibrary.simpleMessage(
      "keep the original audio or remove it to save more space",
    ),
    "automatic": MessageLookupByLibrary.simpleMessage("auto"),
    "balanced": MessageLookupByLibrary.simpleMessage("balanced"),
    "balancedPresetDescription": MessageLookupByLibrary.simpleMessage(
      "smaller file with a balanced look",
    ),
    "better": MessageLookupByLibrary.simpleMessage("better"),
    "bitrateReducedDescription": MessageLookupByLibrary.simpleMessage(
      "bitrate will be reduced to save space",
    ),
    "bugReportBody": MessageLookupByLibrary.simpleMessage(
      "Please describe what happened and how to reproduce it.",
    ),
    "cacheClearFailed": MessageLookupByLibrary.simpleMessage(
      "failed to clear cache",
    ),
    "cacheCleared": MessageLookupByLibrary.simpleMessage("cache cleared"),
    "cancel": MessageLookupByLibrary.simpleMessage("cancel"),
    "changelogDone": MessageLookupByLibrary.simpleMessage("got it"),
    "changelogSubtitle": MessageLookupByLibrary.simpleMessage(
      "changes from updates you have not seen yet",
    ),
    "changelogTitle": m2,
    "clearCache": MessageLookupByLibrary.simpleMessage("clear cache"),
    "clearCacheDescription": MessageLookupByLibrary.simpleMessage(
      "removes temporary app files. videos saved to your gallery remain untouched",
    ),
    "codec": MessageLookupByLibrary.simpleMessage("codec"),
    "codecDescription": MessageLookupByLibrary.simpleMessage(
      "H.264 works everywhere; HEVC can be smaller but may fall back to H.264",
    ),
    "compareVideos": MessageLookupByLibrary.simpleMessage("compare"),
    "compress": MessageLookupByLibrary.simpleMessage("compress"),
    "compressed": MessageLookupByLibrary.simpleMessage("compressed"),
    "compressedVideo": MessageLookupByLibrary.simpleMessage("after"),
    "compressing": MessageLookupByLibrary.simpleMessage("compressing..."),
    "compressionCancelled": MessageLookupByLibrary.simpleMessage(
      "compression cancelled",
    ),
    "compressionComplete": MessageLookupByLibrary.simpleMessage(
      "compression complete",
    ),
    "compressionCompleted": MessageLookupByLibrary.simpleMessage(
      "compression completed",
    ),
    "compressionFailed": MessageLookupByLibrary.simpleMessage(
      "compression failed",
    ),
    "compressionFailedDescription": MessageLookupByLibrary.simpleMessage(
      "we couldn\'t compress this video. try again or choose another one.",
    ),
    "compressionSpaceRequired": m3,
    "compressionUnreadable": MessageLookupByLibrary.simpleMessage(
      "couldn’t read this video.",
    ),
    "compressionUnsupported": MessageLookupByLibrary.simpleMessage(
      "unsupported video format or codec.",
    ),
    "darkTheme": MessageLookupByLibrary.simpleMessage("dark theme"),
    "darkThemeDescription": MessageLookupByLibrary.simpleMessage(
      "use the dark appearance",
    ),
    "emailCopied": MessageLookupByLibrary.simpleMessage("email copied"),
    "english": MessageLookupByLibrary.simpleMessage("english"),
    "estimatingTimeRemaining": MessageLookupByLibrary.simpleMessage(
      "estimating time remaining...",
    ),
    "failed": MessageLookupByLibrary.simpleMessage("failed"),
    "failedToPickVideos": MessageLookupByLibrary.simpleMessage(
      "choose a video file",
    ),
    "failedToSave": MessageLookupByLibrary.simpleMessage(
      "couldn\'t save the videos. try again",
    ),
    "failedToShare": MessageLookupByLibrary.simpleMessage(
      "couldn\'t share the videos. try again",
    ),
    "failedToShareStatistics": MessageLookupByLibrary.simpleMessage(
      "couldn\'t share the statistics. try again",
    ),
    "frameRate": MessageLookupByLibrary.simpleMessage("frame rate"),
    "frameRateDescription": MessageLookupByLibrary.simpleMessage(
      "limit output frames per second; higher source rates are left unchanged",
    ),
    "getStarted": MessageLookupByLibrary.simpleMessage("get started"),
    "githubRepository": MessageLookupByLibrary.simpleMessage(
      "github repository",
    ),
    "githubStarPrompt": MessageLookupByLibrary.simpleMessage(
      "Support minimo with a star on GitHub?",
    ),
    "good": MessageLookupByLibrary.simpleMessage("good"),
    "hdrToSdrHint": MessageLookupByLibrary.simpleMessage(
      "HDR video will be converted to SDR — colours may change slightly",
    ),
    "hdrToSdrLabel": MessageLookupByLibrary.simpleMessage("HDR → SDR"),
    "hevcFallbackNotice": MessageLookupByLibrary.simpleMessage(
      "HEVC wasn\'t available, so this video was saved as H.264",
    ),
    "high": MessageLookupByLibrary.simpleMessage("high"),
    "holdToCancelCompression": MessageLookupByLibrary.simpleMessage(
      "hold the button to cancel compression",
    ),
    "holdToClearCache": MessageLookupByLibrary.simpleMessage(
      "hold the button to clear cache",
    ),
    "holdToDeleteOriginals": MessageLookupByLibrary.simpleMessage(
      "hold the button to delete originals",
    ),
    "howCompressionWorksBody": MessageLookupByLibrary.simpleMessage(
      "minimo makes a new copy of your video and stores it more efficiently. it can lower the bitrate, reduce the picture size, or remove audio if you choose that.\n\nlower bitrate means the video keeps fewer tiny details that are hard to notice. lower resolution means each frame has fewer pixels. both reduce file size.\n\nyour original video stays untouched, and compression happens on your device.",
    ),
    "howCompressionWorksTitle": MessageLookupByLibrary.simpleMessage(
      "how video gets smaller",
    ),
    "iosBackgroundCompressionWarning": MessageLookupByLibrary.simpleMessage(
      "keep minimo open during compression. if you leave, the current video restarts when you return",
    ),
    "keepHdrHint": MessageLookupByLibrary.simpleMessage(
      "HDR videos use HEVC to keep HDR when supported. Otherwise, they convert to SDR.",
    ),
    "keepsOriginalWhenSavingsLow": MessageLookupByLibrary.simpleMessage(
      "keeps the original if it saves less than 10%",
    ),
    "language": MessageLookupByLibrary.simpleMessage("language"),
    "languageDescription": MessageLookupByLibrary.simpleMessage(
      "select the language for the app",
    ),
    "leave": MessageLookupByLibrary.simpleMessage("leave"),
    "leaveWithoutSaving": MessageLookupByLibrary.simpleMessage(
      "leave without saving",
    ),
    "loadingExitMessage": MessageLookupByLibrary.simpleMessage(
      "leave while the selected videos are still loading?",
    ),
    "loadingExitTitle": MessageLookupByLibrary.simpleMessage(
      "videos are still loading",
    ),
    "loadingManyVideosHint": MessageLookupByLibrary.simpleMessage(
      "downloading from cloud storage or copying large files may take longer",
    ),
    "loadingVideos": MessageLookupByLibrary.simpleMessage(
      "importing videos...",
    ),
    "low": MessageLookupByLibrary.simpleMessage("low"),
    "madeByKhlebobul": MessageLookupByLibrary.simpleMessage("by khlebobul"),
    "medium": MessageLookupByLibrary.simpleMessage("medium"),
    "metadataPreservationIncomplete": MessageLookupByLibrary.simpleMessage(
      "some gallery metadata could not be copied",
    ),
    "minutesRemaining": m4,
    "myOtherApps": MessageLookupByLibrary.simpleMessage("my other apps"),
    "myWebsite": MessageLookupByLibrary.simpleMessage("my website"),
    "next": MessageLookupByLibrary.simpleMessage("next"),
    "noAudio": MessageLookupByLibrary.simpleMessage("no audio"),
    "noSavingsHint": MessageLookupByLibrary.simpleMessage(
      "try another mode — this won\'t make it smaller",
    ),
    "onDeviceOpenSource": MessageLookupByLibrary.simpleMessage(
      "on device • open source",
    ),
    "onboardingPickDescription": MessageLookupByLibrary.simpleMessage(
      "choose one or several videos. minimo works with local files and keeps the originals untouched",
    ),
    "onboardingPickTitle": MessageLookupByLibrary.simpleMessage("pick videos"),
    "onboardingQualityDescription": MessageLookupByLibrary.simpleMessage(
      "choose a quality preset or adjust resolution and audio manually",
    ),
    "onboardingQualityTitle": MessageLookupByLibrary.simpleMessage(
      "choose what changes",
    ),
    "onboardingSaveDescription": MessageLookupByLibrary.simpleMessage(
      "compression happens on your device. videos are not uploaded anywhere; save the smaller copy when you like the result",
    ),
    "onboardingSaveTitle": MessageLookupByLibrary.simpleMessage(
      "private by default",
    ),
    "openSourceNote": MessageLookupByLibrary.simpleMessage(
      "minimo (video) is open source. explore the code, follow the project or get in touch",
    ),
    "original": MessageLookupByLibrary.simpleMessage("original"),
    "originalDeletionFailed": MessageLookupByLibrary.simpleMessage(
      "some originals could not be deleted",
    ),
    "originalVideo": MessageLookupByLibrary.simpleMessage("before"),
    "overheatWarning": MessageLookupByLibrary.simpleMessage(
      "compression can slow down if your device gets hot",
    ),
    "photoAppDescription": MessageLookupByLibrary.simpleMessage(
      "make photos smaller, right on your phone",
    ),
    "photoAppPromptTitle": MessageLookupByLibrary.simpleMessage(
      "compress photos too?",
    ),
    "pickFromFiles": MessageLookupByLibrary.simpleMessage("from files"),
    "pickFromGallery": MessageLookupByLibrary.simpleMessage("from gallery"),
    "preventScreenSleep": MessageLookupByLibrary.simpleMessage(
      "keep screen awake",
    ),
    "preventScreenSleepDescription": MessageLookupByLibrary.simpleMessage(
      "prevents the screen from sleeping while videos are loading or compressing",
    ),
    "projectWebsite": MessageLookupByLibrary.simpleMessage("project website"),
    "quality": MessageLookupByLibrary.simpleMessage("quality"),
    "qualityPresetDescription": MessageLookupByLibrary.simpleMessage(
      "keep the most detail",
    ),
    "rateTheApp": MessageLookupByLibrary.simpleMessage("rate the app"),
    "replaceOriginal": MessageLookupByLibrary.simpleMessage("replace original"),
    "replaceOriginalDescription": MessageLookupByLibrary.simpleMessage(
      "the compressed video will be saved, then Photos will ask to confirm deleting the original",
    ),
    "reportBug": MessageLookupByLibrary.simpleMessage("report a bug"),
    "resolution": MessageLookupByLibrary.simpleMessage("resolution"),
    "resolutionDescription": MessageLookupByLibrary.simpleMessage(
      "reduce dimensions for the biggest size savings",
    ),
    "resolutionReducedHdDescription": MessageLookupByLibrary.simpleMessage(
      "resolution will be reduced to hd",
    ),
    "resolutionReducedSdDescription": MessageLookupByLibrary.simpleMessage(
      "resolution will be reduced to sd",
    ),
    "russian": MessageLookupByLibrary.simpleMessage("русский"),
    "save": MessageLookupByLibrary.simpleMessage("save"),
    "saveAsNew": MessageLookupByLibrary.simpleMessage("save as new"),
    "saveAsNewDescription": MessageLookupByLibrary.simpleMessage(
      "keep the original and save a new gallery video",
    ),
    "saveBesideOriginal": MessageLookupByLibrary.simpleMessage(
      "save beside original",
    ),
    "saveBesideOriginalDescription": MessageLookupByLibrary.simpleMessage(
      "keep the original and copy its gallery date and metadata",
    ),
    "saveOptionsTitle": MessageLookupByLibrary.simpleMessage("how to save"),
    "saveVideos": m5,
    "saveVideosToAlbum": MessageLookupByLibrary.simpleMessage(
      "save videos to album",
    ),
    "saveVideosToAlbumDescription": m6,
    "saved": MessageLookupByLibrary.simpleMessage("saved"),
    "savedButOriginalsNotDeleted": m7,
    "savedVideosAndDeletedOriginals": m8,
    "savedVideosToGallery": m9,
    "savedWithWarnings": m10,
    "secondsRemaining": m11,
    "settings": MessageLookupByLibrary.simpleMessage("settings"),
    "share": MessageLookupByLibrary.simpleMessage("share"),
    "shareAppText": m12,
    "shareOrSave": MessageLookupByLibrary.simpleMessage("share or save to…"),
    "shareStatisticsText": m13,
    "shareWithFriends": MessageLookupByLibrary.simpleMessage(
      "share with friends",
    ),
    "showOverheatWarning": MessageLookupByLibrary.simpleMessage(
      "show overheat warning",
    ),
    "showOverheatWarningDescription": MessageLookupByLibrary.simpleMessage(
      "shows a small banner during compression when the device may slow down",
    ),
    "simpleOptions": MessageLookupByLibrary.simpleMessage("simple"),
    "skip": MessageLookupByLibrary.simpleMessage("skip"),
    "small": MessageLookupByLibrary.simpleMessage("small"),
    "smaller": MessageLookupByLibrary.simpleMessage("smaller"),
    "smallerPresetDescription": MessageLookupByLibrary.simpleMessage(
      "make the smallest file",
    ),
    "spaceSavedStat": MessageLookupByLibrary.simpleMessage("space saved"),
    "statistics": MessageLookupByLibrary.simpleMessage("statistics"),
    "statisticsSinceVersion": MessageLookupByLibrary.simpleMessage(
      "statistics may be incomplete: stored locally and collected only since version 1.0.8.",
    ),
    "stay": MessageLookupByLibrary.simpleMessage("stay"),
    "stereo": MessageLookupByLibrary.simpleMessage("stereo"),
    "system": MessageLookupByLibrary.simpleMessage("system"),
    "todo": MessageLookupByLibrary.simpleMessage("TODO"),
    "tryAgain": MessageLookupByLibrary.simpleMessage("try again"),
    "unsavedResultsMessage": MessageLookupByLibrary.simpleMessage(
      "leave without saving the compressed videos?",
    ),
    "unsavedResultsTitle": MessageLookupByLibrary.simpleMessage(
      "videos not saved",
    ),
    "videoBitrate": MessageLookupByLibrary.simpleMessage("video bitrate"),
    "videoBitrateDescription": MessageLookupByLibrary.simpleMessage(
      "set a target bitrate or let the quality preset choose it",
    ),
    "videoPreviewUnavailable": MessageLookupByLibrary.simpleMessage(
      "preview unavailable",
    ),
    "videoProgress": m14,
    "videosCompressed": m15,
    "videosCompressedStat": MessageLookupByLibrary.simpleMessage(
      "videos compressed",
    ),
    "waiting": MessageLookupByLibrary.simpleMessage("waiting"),
    "xTwitter": MessageLookupByLibrary.simpleMessage("x (twitter)"),
    "youSavedSize": m16,
  };
}
