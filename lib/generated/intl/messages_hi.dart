// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a hi locale. All the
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
  String get localeName => 'hi';

  static String m0(prefix) => "\"${prefix}\" प्रीफ़िक्स जोड़ें";

  static String m1(prefix) =>
      "मूल फ़ाइल नाम से पहले \"${prefix}\" जोड़ता है। बंद करने पर मूल नाम रहता है";

  static String m2(version) => "${version} में नया";

  static String m3(needed, available) =>
      "जगह कम है। लगभग ${needed} MB चाहिए, ${available} MB उपलब्ध है।";

  static String m4(count) =>
      "${Intl.plural(count, one: 'लगभग 1 मिनट बाक़ी', other: 'लगभग ${count} मिनट बाक़ी')}";

  static String m5(count) =>
      "${Intl.plural(count, one: '1 वीडियो सेव करें', other: '${count} वीडियो सेव करें')}";

  static String m6(album) =>
      "कंप्रेस्ड वीडियो को ${album} एल्बम में सेव करता है";

  static String m7(error) => "वीडियो सेव हुए, पर कुछ मूल नहीं हटे: ${error}";

  static String m8(saved, deleted) =>
      "${saved} वीडियो सेव, ${deleted} मूल हटाए";

  static String m9(count) =>
      "${Intl.plural(count, one: '1 वीडियो गैलरी में सेव', other: '${count} वीडियो गैलरी में सेव')}";

  static String m10(error) => "वीडियो कुछ समस्याओं के साथ सेव हुए: ${error}";

  static String m11(count) =>
      "${Intl.plural(count, one: 'लगभग 1 सेकंड बाक़ी', other: 'लगभग ${count} सेकंड बाक़ी')}";

  static String m12(url) =>
      "minimo (video) आज़माएँ — फ़ोन पर वीडियो छोटे करने का आसान ऐप: ${url}";

  static String m13(count, size, url) =>
      "minimo (video) के साथ मेरे नतीजे 🎬\nकंप्रेस किए गए वीडियो: ${count}\nबचाई गई जगह: ${size}\n\nminimo आज़माएँ और अपने फ़ोन में जगह खाली करें: ${url}";

  static String m14(current, total) => "वीडियो ${current} / ${total}";

  static String m15(completed, total) =>
      "${total} में से ${completed} वीडियो कंप्रेस्ड";

  static String m16(size) => "आपने ${size} बचाया";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("ऐप के बारे में"),
    "aboutStory": MessageLookupByLibrary.simpleMessage(
      "minimo (video) एक साधारण परेशानी से बना।\n\nयह प्रोजेक्ट सभी को मोबाइल पर वीडियो कंप्रेस करने, स्टोरेज बचाने और ज़रूरी पल सहेजने का आसान और मुफ़्त तरीक़ा देता है।",
    ),
    "addPrefix": m0,
    "addPrefixDescription": m1,
    "advancedOptions": MessageLookupByLibrary.simpleMessage("उन्नत"),
    "alreadyOptimized": MessageLookupByLibrary.simpleMessage(
      "पहले से ऑप्टिमाइज़्ड",
    ),
    "alreadyOptimizedDescription": MessageLookupByLibrary.simpleMessage(
      "यह वीडियो पहले से छोटा है। कम क्वालिटी या दूसरा वीडियो चुनें।",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("minimo (video)"),
    "audio": MessageLookupByLibrary.simpleMessage("ऑडियो"),
    "audioDescription": MessageLookupByLibrary.simpleMessage(
      "मूल ऑडियो रखें या स्पेस बचाने के लिए हटाएँ",
    ),
    "automatic": MessageLookupByLibrary.simpleMessage("ऑटो"),
    "balanced": MessageLookupByLibrary.simpleMessage("संतुलित"),
    "balancedPresetDescription": MessageLookupByLibrary.simpleMessage(
      "संतुलित रूप के साथ छोटी फ़ाइल",
    ),
    "better": MessageLookupByLibrary.simpleMessage("बेहतर"),
    "bitrateReducedDescription": MessageLookupByLibrary.simpleMessage(
      "स्पेस बचाने के लिए बिटरेट घटेगा",
    ),
    "bugReportBody": MessageLookupByLibrary.simpleMessage(
      "बताएँ कि क्या हुआ और समस्या को दोबारा कैसे देखा जा सकता है।",
    ),
    "cacheClearFailed": MessageLookupByLibrary.simpleMessage(
      "कैश साफ़ नहीं हुआ",
    ),
    "cacheCleared": MessageLookupByLibrary.simpleMessage("कैश साफ़"),
    "cancel": MessageLookupByLibrary.simpleMessage("रद्द करें"),
    "changelogDone": MessageLookupByLibrary.simpleMessage("समझ गया"),
    "changelogSubtitle": MessageLookupByLibrary.simpleMessage(
      "अनदेखे अपडेट के बदलाव",
    ),
    "changelogTitle": m2,
    "clearCache": MessageLookupByLibrary.simpleMessage("कैश साफ़ करें"),
    "clearCacheDescription": MessageLookupByLibrary.simpleMessage(
      "अस्थायी ऐप फ़ाइलें हटाता है। गैलरी वीडियो सुरक्षित रहते हैं",
    ),
    "codec": MessageLookupByLibrary.simpleMessage("कोडेक"),
    "codecDescription": MessageLookupByLibrary.simpleMessage(
      "H.264 हर जगह चलता है; HEVC छोटा हो सकता है पर H.264 पर लौट सकता है",
    ),
    "compareVideos": MessageLookupByLibrary.simpleMessage("तुलना"),
    "compress": MessageLookupByLibrary.simpleMessage("कंप्रेस करें"),
    "compressed": MessageLookupByLibrary.simpleMessage("कंप्रेस्ड"),
    "compressedVideo": MessageLookupByLibrary.simpleMessage("बाद में"),
    "compressing": MessageLookupByLibrary.simpleMessage("कंप्रेस हो रहा है..."),
    "compressionCancelled": MessageLookupByLibrary.simpleMessage(
      "कंप्रेशन रद्द",
    ),
    "compressionComplete": MessageLookupByLibrary.simpleMessage(
      "कंप्रेशन पूरा",
    ),
    "compressionCompleted": MessageLookupByLibrary.simpleMessage(
      "कंप्रेशन पूरा हुआ",
    ),
    "compressionFailed": MessageLookupByLibrary.simpleMessage("कंप्रेशन असफल"),
    "compressionFailedDescription": MessageLookupByLibrary.simpleMessage(
      "यह वीडियो कंप्रेस नहीं हुआ। फिर कोशिश करें या दूसरा चुनें।",
    ),
    "compressionSpaceRequired": m3,
    "compressionUnreadable": MessageLookupByLibrary.simpleMessage(
      "वीडियो पढ़ा नहीं जा सका।",
    ),
    "compressionUnsupported": MessageLookupByLibrary.simpleMessage(
      "वीडियो फ़ॉर्मैट या कोडेक समर्थित नहीं है।",
    ),
    "darkTheme": MessageLookupByLibrary.simpleMessage("डार्क थीम"),
    "darkThemeDescription": MessageLookupByLibrary.simpleMessage(
      "गहरा रूप इस्तेमाल करें",
    ),
    "emailCopied": MessageLookupByLibrary.simpleMessage("ईमेल कॉपी हुआ"),
    "english": MessageLookupByLibrary.simpleMessage("english"),
    "estimatingTimeRemaining": MessageLookupByLibrary.simpleMessage(
      "बचा समय आँक रहे हैं...",
    ),
    "failed": MessageLookupByLibrary.simpleMessage("असफल"),
    "failedToPickVideos": MessageLookupByLibrary.simpleMessage(
      "वीडियो फ़ाइल चुनें",
    ),
    "failedToSave": MessageLookupByLibrary.simpleMessage(
      "वीडियो सेव नहीं हुए। फिर कोशिश करें",
    ),
    "failedToShare": MessageLookupByLibrary.simpleMessage(
      "वीडियो शेयर नहीं हुए। फिर कोशिश करें",
    ),
    "failedToShareStatistics": MessageLookupByLibrary.simpleMessage(
      "आँकड़े शेयर नहीं हो सके। फिर से कोशिश करें",
    ),
    "frameRate": MessageLookupByLibrary.simpleMessage("फ़्रेम रेट"),
    "frameRateDescription": MessageLookupByLibrary.simpleMessage(
      "आउटपुट फ़्रेम प्रति सेकंड सीमित करता है; कम सोर्स रेट नहीं बदलते",
    ),
    "getStarted": MessageLookupByLibrary.simpleMessage("शुरू करें"),
    "githubRepository": MessageLookupByLibrary.simpleMessage(
      "github रिपॉज़िटरी",
    ),
    "githubStarPrompt": MessageLookupByLibrary.simpleMessage(
      "GitHub पर स्टार देकर minimo का समर्थन करें",
    ),
    "good": MessageLookupByLibrary.simpleMessage("अच्छी"),
    "hdrToSdrHint": MessageLookupByLibrary.simpleMessage(
      "HDR वीडियो SDR में बदला जाएगा — रंग थोड़े बदल सकते हैं",
    ),
    "hdrToSdrLabel": MessageLookupByLibrary.simpleMessage("HDR → SDR"),
    "hevcFallbackNotice": MessageLookupByLibrary.simpleMessage(
      "HEVC नहीं मिला, इसलिए वीडियो H.264 में सेव हुआ",
    ),
    "high": MessageLookupByLibrary.simpleMessage("उच्च"),
    "holdToCancelCompression": MessageLookupByLibrary.simpleMessage(
      "कंप्रेशन रोकने के लिए बटन दबाए रखें",
    ),
    "holdToClearCache": MessageLookupByLibrary.simpleMessage(
      "कैश साफ़ करने के लिए बटन दबाए रखें",
    ),
    "holdToDeleteOriginals": MessageLookupByLibrary.simpleMessage(
      "मूल हटाने के लिए बटन दबाए रखें",
    ),
    "howCompressionWorksBody": MessageLookupByLibrary.simpleMessage(
      "minimo वीडियो की नई कॉपी बनाकर उसे बेहतर तरीके से स्टोर करता है। यह बिटरेट, रिज़ॉल्यूशन घटा सकता है या ऑडियो हटा सकता है।\n\nकम बिटरेट और रिज़ॉल्यूशन फ़ाइल को छोटा करते हैं।\n\nमूल वीडियो नहीं बदलता और कंप्रेशन आपके डिवाइस पर होता है।",
    ),
    "howCompressionWorksTitle": MessageLookupByLibrary.simpleMessage(
      "वीडियो छोटा कैसे होता है",
    ),
    "iosBackgroundCompressionWarning": MessageLookupByLibrary.simpleMessage(
      "कंप्रेशन के दौरान minimo खुला रखें। बाहर जाने पर वर्तमान वीडियो फिर शुरू होगा",
    ),
    "keepHdrHint": MessageLookupByLibrary.simpleMessage(
      "जहाँ संभव है, HDR वीडियो में HDR बनाए रखने के लिए HEVC का इस्तेमाल होता है। अन्यथा वीडियो SDR में बदले जाते हैं।",
    ),
    "keepsOriginalWhenSavingsLow": MessageLookupByLibrary.simpleMessage(
      "10% से कम बचत पर मूल वीडियो रखा जाता है",
    ),
    "language": MessageLookupByLibrary.simpleMessage("भाषा"),
    "languageDescription": MessageLookupByLibrary.simpleMessage(
      "ऐप की भाषा चुनें",
    ),
    "leave": MessageLookupByLibrary.simpleMessage("बाहर निकलें"),
    "leaveWithoutSaving": MessageLookupByLibrary.simpleMessage("बिना सेव जाएँ"),
    "loadingExitMessage": MessageLookupByLibrary.simpleMessage(
      "चुने गए वीडियो लोड होते समय बाहर निकलें?",
    ),
    "loadingExitTitle": MessageLookupByLibrary.simpleMessage(
      "वीडियो अभी लोड हो रहे हैं",
    ),
    "loadingManyVideosHint": MessageLookupByLibrary.simpleMessage(
      "क्लाउड से डाउनलोड या बड़ी फ़ाइल कॉपी होने में समय लग सकता है",
    ),
    "loadingVideos": MessageLookupByLibrary.simpleMessage(
      "वीडियो इंपोर्ट हो रहे हैं...",
    ),
    "low": MessageLookupByLibrary.simpleMessage("कम"),
    "madeByKhlebobul": MessageLookupByLibrary.simpleMessage("khlebobul द्वारा"),
    "medium": MessageLookupByLibrary.simpleMessage("मध्यम"),
    "metadataPreservationIncomplete": MessageLookupByLibrary.simpleMessage(
      "कुछ गैलरी मेटाडेटा कॉपी नहीं हुआ",
    ),
    "minutesRemaining": m4,
    "myOtherApps": MessageLookupByLibrary.simpleMessage("मेरे अन्य ऐप"),
    "myWebsite": MessageLookupByLibrary.simpleMessage("मेरी वेबसाइट"),
    "next": MessageLookupByLibrary.simpleMessage("अगला"),
    "noAudio": MessageLookupByLibrary.simpleMessage("बिना ऑडियो"),
    "noSavingsHint": MessageLookupByLibrary.simpleMessage(
      "दूसरा मोड आज़माएँ — यह छोटा नहीं करेगा",
    ),
    "onDeviceOpenSource": MessageLookupByLibrary.simpleMessage(
      "डिवाइस पर • ओपन सोर्स",
    ),
    "onboardingPickDescription": MessageLookupByLibrary.simpleMessage(
      "एक या कई वीडियो चुनें। minimo लोकल फ़ाइलों के साथ काम करता है और मूल वीडियो नहीं बदलता",
    ),
    "onboardingPickTitle": MessageLookupByLibrary.simpleMessage("वीडियो चुनें"),
    "onboardingQualityDescription": MessageLookupByLibrary.simpleMessage(
      "क्वालिटी प्रीसेट चुनें या रिज़ॉल्यूशन और ऑडियो खुद सेट करें",
    ),
    "onboardingQualityTitle": MessageLookupByLibrary.simpleMessage(
      "क्या बदलना है चुनें",
    ),
    "onboardingSaveDescription": MessageLookupByLibrary.simpleMessage(
      "कंप्रेशन आपके डिवाइस पर होता है। वीडियो कहीं अपलोड नहीं होते; परिणाम पसंद आने पर छोटी कॉपी सेव करें",
    ),
    "onboardingSaveTitle": MessageLookupByLibrary.simpleMessage(
      "डिफ़ॉल्ट रूप से निजी",
    ),
    "openSourceNote": MessageLookupByLibrary.simpleMessage(
      "minimo (video) ओपन सोर्स है। कोड देखें, प्रोजेक्ट फ़ॉलो करें या संपर्क करें",
    ),
    "original": MessageLookupByLibrary.simpleMessage("मूल"),
    "originalDeletionFailed": MessageLookupByLibrary.simpleMessage(
      "कुछ मूल नहीं हटे",
    ),
    "originalVideo": MessageLookupByLibrary.simpleMessage("पहले"),
    "overheatWarning": MessageLookupByLibrary.simpleMessage(
      "डिवाइस गरम होने पर कंप्रेशन धीमा हो सकता है",
    ),
    "photoAppDescription": MessageLookupByLibrary.simpleMessage(
      "सीधे अपने फ़ोन पर फ़ोटो का आकार कम करें",
    ),
    "photoAppPromptTitle": MessageLookupByLibrary.simpleMessage(
      "फ़ोटो भी संपीड़ित करें?",
    ),
    "pickFromFiles": MessageLookupByLibrary.simpleMessage("फ़ाइलों से"),
    "pickFromGallery": MessageLookupByLibrary.simpleMessage("गैलरी से"),
    "preventScreenSleep": MessageLookupByLibrary.simpleMessage(
      "स्क्रीन चालू रखें",
    ),
    "preventScreenSleepDescription": MessageLookupByLibrary.simpleMessage(
      "लोडिंग या कंप्रेशन के दौरान स्क्रीन को सोने नहीं देता",
    ),
    "projectWebsite": MessageLookupByLibrary.simpleMessage("प्रोजेक्ट वेबसाइट"),
    "quality": MessageLookupByLibrary.simpleMessage("क्वालिटी"),
    "qualityPresetDescription": MessageLookupByLibrary.simpleMessage(
      "सबसे ज़्यादा विवरण रखता है",
    ),
    "rateTheApp": MessageLookupByLibrary.simpleMessage("ऐप को रेट करें"),
    "replaceOriginal": MessageLookupByLibrary.simpleMessage("मूल बदलें"),
    "replaceOriginalDescription": MessageLookupByLibrary.simpleMessage(
      "कंप्रेस्ड वीडियो सेव होगा, फिर फ़ोटो मूल वीडियो हटाने की पुष्टि मांगेगा",
    ),
    "reportBug": MessageLookupByLibrary.simpleMessage("समस्या की रिपोर्ट करें"),
    "resolution": MessageLookupByLibrary.simpleMessage("रिज़ॉल्यूशन"),
    "resolutionDescription": MessageLookupByLibrary.simpleMessage(
      "सबसे ज़्यादा स्पेस बचाने के लिए आकार घटाएँ",
    ),
    "resolutionReducedHdDescription": MessageLookupByLibrary.simpleMessage(
      "रिज़ॉल्यूशन hd होगा",
    ),
    "resolutionReducedSdDescription": MessageLookupByLibrary.simpleMessage(
      "रिज़ॉल्यूशन sd होगा",
    ),
    "russian": MessageLookupByLibrary.simpleMessage("русский"),
    "save": MessageLookupByLibrary.simpleMessage("सेव"),
    "saveAsNew": MessageLookupByLibrary.simpleMessage("नया सेव करें"),
    "saveAsNewDescription": MessageLookupByLibrary.simpleMessage(
      "मूल रखें और गैलरी में नया वीडियो सेव करें",
    ),
    "saveBesideOriginal": MessageLookupByLibrary.simpleMessage(
      "मूल के पास सेव करें",
    ),
    "saveBesideOriginalDescription": MessageLookupByLibrary.simpleMessage(
      "मूल रखें और उसकी तारीख व मेटाडेटा कॉपी करें",
    ),
    "saveOptionsTitle": MessageLookupByLibrary.simpleMessage("कैसे सेव करें"),
    "saveVideos": m5,
    "saveVideosToAlbum": MessageLookupByLibrary.simpleMessage(
      "वीडियो एल्बम में सेव करें",
    ),
    "saveVideosToAlbumDescription": m6,
    "saved": MessageLookupByLibrary.simpleMessage("सेव हुआ"),
    "savedButOriginalsNotDeleted": m7,
    "savedVideosAndDeletedOriginals": m8,
    "savedVideosToGallery": m9,
    "savedWithWarnings": m10,
    "secondsRemaining": m11,
    "settings": MessageLookupByLibrary.simpleMessage("सेटिंग्स"),
    "share": MessageLookupByLibrary.simpleMessage("शेयर"),
    "shareAppText": m12,
    "shareOrSave": MessageLookupByLibrary.simpleMessage("शेयर या सेव…"),
    "shareStatisticsText": m13,
    "shareWithFriends": MessageLookupByLibrary.simpleMessage(
      "दोस्तों के साथ शेयर करें",
    ),
    "showOverheatWarning": MessageLookupByLibrary.simpleMessage(
      "ओवरहीट चेतावनी दिखाएँ",
    ),
    "showOverheatWarningDescription": MessageLookupByLibrary.simpleMessage(
      "डिवाइस धीमा हो सकने पर कंप्रेशन के दौरान छोटा बैनर दिखाता है",
    ),
    "simpleOptions": MessageLookupByLibrary.simpleMessage("सरल"),
    "skip": MessageLookupByLibrary.simpleMessage("छोड़ें"),
    "small": MessageLookupByLibrary.simpleMessage("छोटा"),
    "smaller": MessageLookupByLibrary.simpleMessage("छोटा"),
    "smallerPresetDescription": MessageLookupByLibrary.simpleMessage(
      "सबसे छोटी फ़ाइल बनाता है",
    ),
    "spaceSavedStat": MessageLookupByLibrary.simpleMessage("बचाया गया स्थान"),
    "statistics": MessageLookupByLibrary.simpleMessage("आँकड़े"),
    "statisticsSinceVersion": MessageLookupByLibrary.simpleMessage(
      "आँकड़े अधूरे हो सकते हैं: वे लोकल रूप से संग्रहीत हैं और केवल संस्करण 1.0.8 से एकत्र किए जा रहे हैं।",
    ),
    "stay": MessageLookupByLibrary.simpleMessage("रुकें"),
    "stereo": MessageLookupByLibrary.simpleMessage("स्टीरियो"),
    "system": MessageLookupByLibrary.simpleMessage("सिस्टम"),
    "todo": MessageLookupByLibrary.simpleMessage("जल्द आ रहा है"),
    "tryAgain": MessageLookupByLibrary.simpleMessage("फिर कोशिश करें"),
    "unsavedResultsMessage": MessageLookupByLibrary.simpleMessage(
      "कंप्रेस्ड वीडियो सेव किए बिना जाएँ?",
    ),
    "unsavedResultsTitle": MessageLookupByLibrary.simpleMessage(
      "वीडियो सेव नहीं हुए",
    ),
    "videoBitrate": MessageLookupByLibrary.simpleMessage("वीडियो बिटरेट"),
    "videoBitrateDescription": MessageLookupByLibrary.simpleMessage(
      "लक्ष्य बिटरेट सेट करें या प्रीसेट को चुनने दें",
    ),
    "videoPreviewUnavailable": MessageLookupByLibrary.simpleMessage(
      "प्रीव्यू उपलब्ध नहीं",
    ),
    "videoProgress": m14,
    "videosCompressed": m15,
    "videosCompressedStat": MessageLookupByLibrary.simpleMessage(
      "कंप्रेस किए गए वीडियो",
    ),
    "waiting": MessageLookupByLibrary.simpleMessage("इंतज़ार"),
    "xTwitter": MessageLookupByLibrary.simpleMessage("x (twitter)"),
    "youSavedSize": m16,
  };
}
