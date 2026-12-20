// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class SHi extends S {
  SHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'khlebobul द्वारा';

  @override
  String get skip => 'छोड़ें';

  @override
  String get next => 'अगला';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get onboardingPickTitle => 'वीडियो चुनें';

  @override
  String get onboardingPickDescription =>
      'एक या कई वीडियो चुनें। minimo लोकल फ़ाइलों के साथ काम करता है और मूल वीडियो नहीं बदलता';

  @override
  String get onboardingQualityTitle => 'क्या बदलना है चुनें';

  @override
  String get onboardingQualityDescription =>
      'क्वालिटी प्रीसेट चुनें या रिज़ॉल्यूशन और ऑडियो खुद सेट करें';

  @override
  String get onboardingSaveTitle => 'डिफ़ॉल्ट रूप से निजी';

  @override
  String get onboardingSaveDescription =>
      'कंप्रेशन आपके डिवाइस पर होता है। वीडियो कहीं अपलोड नहीं होते; परिणाम पसंद आने पर छोटी कॉपी सेव करें';

  @override
  String get todo => 'जल्द आ रहा है';

  @override
  String get about => 'ऐप के बारे में';

  @override
  String get aboutStory =>
      'minimo (video) एक साधारण परेशानी से बना।\n\nयह प्रोजेक्ट सभी को मोबाइल पर वीडियो कंप्रेस करने, स्टोरेज बचाने और ज़रूरी पल सहेजने का आसान और मुफ़्त तरीक़ा देता है।';

  @override
  String get howCompressionWorksTitle => 'वीडियो छोटा कैसे होता है';

  @override
  String get howCompressionWorksBody =>
      'minimo वीडियो की नई कॉपी बनाकर उसे बेहतर तरीके से स्टोर करता है। यह बिटरेट, रिज़ॉल्यूशन घटा सकता है या ऑडियो हटा सकता है।\n\nकम बिटरेट और रिज़ॉल्यूशन फ़ाइल को छोटा करते हैं।\n\nमूल वीडियो नहीं बदलता और कंप्रेशन आपके डिवाइस पर होता है।';

  @override
  String get openSourceNote =>
      'minimo (video) ओपन सोर्स है। कोड देखें, प्रोजेक्ट फ़ॉलो करें या संपर्क करें';

  @override
  String get rateTheApp => 'ऐप को रेट करें';

  @override
  String get shareWithFriends => 'दोस्तों के साथ शेयर करें';

  @override
  String get reportBug => 'समस्या की रिपोर्ट करें';

  @override
  String get bugReportBody =>
      'बताएँ कि क्या हुआ और समस्या को दोबारा कैसे देखा जा सकता है।';

  @override
  String shareAppText(String url) {
    return 'minimo (video) आज़माएँ — फ़ोन पर वीडियो छोटे करने का आसान ऐप: $url';
  }

  @override
  String changelogTitle(String version) {
    return '$version में नया';
  }

  @override
  String get changelogSubtitle => 'अनदेखे अपडेट के बदलाव';

  @override
  String get changelogDone => 'समझ गया';

  @override
  String get projectWebsite => 'प्रोजेक्ट वेबसाइट';

  @override
  String get githubRepository => 'github रिपॉज़िटरी';

  @override
  String get githubStarPrompt => 'GitHub पर स्टार देकर minimo का समर्थन करें';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'मेरी वेबसाइट';

  @override
  String get myOtherApps => 'मेरे अन्य ऐप';

  @override
  String get emailCopied => 'ईमेल कॉपी हुआ';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get statistics => 'आँकड़े';

  @override
  String get videosCompressedStat => 'कंप्रेस किए गए वीडियो';

  @override
  String get spaceSavedStat => 'बचाया गया स्थान';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'minimo (video) के साथ मेरे नतीजे 🎬\nकंप्रेस किए गए वीडियो: $count\nबचाई गई जगह: $size\n\nminimo आज़माएँ और अपने फ़ोन में जगह खाली करें: $url';
  }

  @override
  String get failedToShareStatistics =>
      'आँकड़े शेयर नहीं हो सके। फिर से कोशिश करें';

  @override
  String get statisticsSinceVersion =>
      'आँकड़े अधूरे हो सकते हैं: वे लोकल रूप से संग्रहीत हैं और केवल संस्करण 1.0.8 से एकत्र किए जा रहे हैं।';

  @override
  String addPrefix(String prefix) {
    return '\"$prefix\" प्रीफ़िक्स जोड़ें';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'मूल फ़ाइल नाम से पहले \"$prefix\" जोड़ता है। बंद करने पर मूल नाम रहता है';
  }

  @override
  String get showOverheatWarning => 'ओवरहीट चेतावनी दिखाएँ';

  @override
  String get showOverheatWarningDescription =>
      'डिवाइस धीमा हो सकने पर कंप्रेशन के दौरान छोटा बैनर दिखाता है';

  @override
  String get saveVideosToAlbum => 'वीडियो एल्बम में सेव करें';

  @override
  String saveVideosToAlbumDescription(String album) {
    return 'कंप्रेस किए गए वीडियो अपने आप $album एल्बम में जोड़ता है';
  }

  @override
  String get saveOptionsTitle => 'कैसे सेव करें';

  @override
  String get saveAsNew => 'नया सेव करें';

  @override
  String get saveAsNewDescription =>
      'मूल रखें और गैलरी में नया वीडियो सेव करें';

  @override
  String get saveBesideOriginal => 'मूल के पास सेव करें';

  @override
  String get saveBesideOriginalDescription =>
      'मूल रखें और उसकी तारीख व मेटाडेटा कॉपी करें';

  @override
  String get replaceOriginal => 'मूल बदलें';

  @override
  String get replaceOriginalDescription =>
      'जहाँ संभव हो, रिकॉर्डिंग की तारीख और मेटाडेटा कॉपी करता है। मूल वीडियो हटाने से पहले फ़ोटो ऐप पुष्टि मांगेगा';

  @override
  String get preventScreenSleep => 'स्क्रीन चालू रखें';

  @override
  String get preventScreenSleepDescription =>
      'लोडिंग या कंप्रेशन के दौरान स्क्रीन को सोने नहीं देता';

  @override
  String get clearCache => 'कैश साफ़ करें';

  @override
  String get clearCacheDescription =>
      'अस्थायी ऐप फ़ाइलें हटाता है। गैलरी वीडियो सुरक्षित रहते हैं';

  @override
  String get holdToClearCache => 'कैश साफ़ करने के लिए बटन दबाए रखें';

  @override
  String get cacheCleared => 'कैश साफ़';

  @override
  String get cacheClearFailed => 'कैश साफ़ नहीं हुआ';

  @override
  String get language => 'भाषा';

  @override
  String get languageDescription => 'ऐप की भाषा चुनें';

  @override
  String get darkTheme => 'डार्क थीम';

  @override
  String get darkThemeDescription => 'गहरा रूप इस्तेमाल करें';

  @override
  String get system => 'सिस्टम';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning => 'डिवाइस गरम होने पर कंप्रेशन धीमा हो सकता है';

  @override
  String get iosBackgroundCompressionWarning =>
      'कंप्रेशन के दौरान minimo खुला रखें। बाहर जाने पर वर्तमान वीडियो फिर शुरू होगा';

  @override
  String get targetSize => 'फ़ाइल का आकार';

  @override
  String get perVideo => 'हर वीडियो की सीमा';

  @override
  String skipWithinLimit(int count, int total) {
    return '$total में से $count वीडियो पहले से सीमा के अंदर हैं। इन्हें छोड़ दिया जाएगा।';
  }

  @override
  String get allWithinLimit =>
      'सभी वीडियो पहले से सीमा के अंदर हैं। कंप्रेस करने के लिए सीमा घटाएँ।';

  @override
  String get smallerTarget => 'छोटा आकार चुनें';

  @override
  String get targetUnreachable =>
      'वीडियो इस सीमा में नहीं आ सका। बड़ा आकार चुनें।';

  @override
  String get positiveTarget => 'शून्य से बड़ा आकार दर्ज करें';

  @override
  String get quality => 'क्वालिटी';

  @override
  String get resolution => 'रिज़ॉल्यूशन';

  @override
  String get high => 'उच्च';

  @override
  String get good => 'अच्छी';

  @override
  String get medium => 'मध्यम';

  @override
  String get low => 'कम';

  @override
  String get small => 'छोटा';

  @override
  String get resolutionDescription =>
      'सबसे ज़्यादा स्पेस बचाने के लिए आकार घटाएँ';

  @override
  String get videoBitrate => 'वीडियो बिटरेट';

  @override
  String get videoBitrateDescription =>
      'लक्ष्य बिटरेट सेट करें या प्रीसेट को चुनने दें';

  @override
  String get automatic => 'ऑटो';

  @override
  String get frameRate => 'फ़्रेम रेट';

  @override
  String get frameRateDescription =>
      'आउटपुट फ़्रेम प्रति सेकंड सीमित करता है; कम सोर्स रेट नहीं बदलते';

  @override
  String get codec => 'कोडेक';

  @override
  String get codecDescription =>
      'H.264 हर जगह चलता है; HEVC छोटा हो सकता है पर H.264 पर लौट सकता है';

  @override
  String get audio => 'ऑडियो';

  @override
  String get audioDescription => 'मूल ऑडियो रखें या स्पेस बचाने के लिए हटाएँ';

  @override
  String get stereo => 'स्टीरियो';

  @override
  String get noAudio => 'बिना ऑडियो';

  @override
  String get original => 'मूल';

  @override
  String get compressed => 'कंप्रेस्ड';

  @override
  String get simpleOptions => 'सरल';

  @override
  String get advancedOptions => 'उन्नत';

  @override
  String get balanced => 'संतुलित';

  @override
  String get qualityPresetDescription => 'सबसे ज़्यादा विवरण रखता है';

  @override
  String get balancedPresetDescription => 'संतुलित रूप के साथ छोटी फ़ाइल';

  @override
  String get smallerPresetDescription => 'सबसे छोटी फ़ाइल बनाता है';

  @override
  String get onDeviceOpenSource => 'डिवाइस पर • ओपन सोर्स';

  @override
  String get keepsOriginalWhenSavingsLow =>
      '10% से कम बचत पर मूल वीडियो रखा जाता है';

  @override
  String get bitrateReducedDescription => 'स्पेस बचाने के लिए बिटरेट घटेगा';

  @override
  String get resolutionReducedHdDescription => 'रिज़ॉल्यूशन hd होगा';

  @override
  String get resolutionReducedSdDescription => 'रिज़ॉल्यूशन sd होगा';

  @override
  String get better => 'बेहतर';

  @override
  String get smaller => 'छोटा';

  @override
  String get noSavingsHint => 'दूसरा मोड आज़माएँ — यह छोटा नहीं करेगा';

  @override
  String get compress => 'कंप्रेस करें';

  @override
  String get compressing => 'कंप्रेस हो रहा है...';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get holdToCancelCompression => 'कंप्रेशन रोकने के लिए बटन दबाए रखें';

  @override
  String get compressionCancelled => 'कंप्रेशन रद्द';

  @override
  String get unsavedResultsTitle => 'वीडियो सेव नहीं हुए';

  @override
  String get unsavedResultsMessage => 'कंप्रेस्ड वीडियो सेव किए बिना जाएँ?';

  @override
  String get leaveWithoutSaving => 'बिना सेव जाएँ';

  @override
  String get stay => 'रुकें';

  @override
  String get loadingExitTitle => 'वीडियो अभी लोड हो रहे हैं';

  @override
  String get loadingExitMessage => 'चुने गए वीडियो लोड होते समय बाहर निकलें?';

  @override
  String get leave => 'बाहर निकलें';

  @override
  String get estimatingTimeRemaining => 'बचा समय आँक रहे हैं...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगभग $count सेकंड बाक़ी',
      one: 'लगभग 1 सेकंड बाक़ी',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगभग $count मिनट बाक़ी',
      one: 'लगभग 1 मिनट बाक़ी',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'गैलरी से';

  @override
  String get pickFromFiles => 'फ़ाइलों से';

  @override
  String get loadingVideos => 'वीडियो इंपोर्ट हो रहे हैं...';

  @override
  String get loadingManyVideosHint =>
      'क्लाउड से डाउनलोड या बड़ी फ़ाइल कॉपी होने में समय लग सकता है';

  @override
  String get keepHdrHint =>
      'जहाँ संभव है, HDR वीडियो में HDR बनाए रखने के लिए HEVC का इस्तेमाल होता है। अन्यथा वीडियो SDR में बदले जाते हैं।';

  @override
  String get hdrToSdrHint =>
      'HDR वीडियो SDR में बदला जाएगा — रंग थोड़े बदल सकते हैं';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => 'वीडियो फ़ाइल चुनें';

  @override
  String get compressionComplete => 'कंप्रेशन पूरा';

  @override
  String get compressionCompleted => 'कंप्रेशन पूरा हुआ';

  @override
  String get compressionFailed => 'कंप्रेशन असफल';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return 'जगह कम है। लगभग $needed MB चाहिए, $available MB उपलब्ध है।';
  }

  @override
  String get compressionUnsupported =>
      'वीडियो फ़ॉर्मैट या कोडेक समर्थित नहीं है।';

  @override
  String get compressionUnreadable => 'वीडियो पढ़ा नहीं जा सका।';

  @override
  String get compressionFailedDescription =>
      'यह वीडियो कंप्रेस नहीं हुआ। फिर कोशिश करें या दूसरा चुनें।';

  @override
  String get alreadyOptimized => 'पहले से ऑप्टिमाइज़्ड';

  @override
  String get alreadyOptimizedDescription =>
      'यह वीडियो पहले से छोटा है। कम क्वालिटी या दूसरा वीडियो चुनें।';

  @override
  String get tryAgain => 'फिर कोशिश करें';

  @override
  String youSavedSize(String size) {
    return 'आपने $size बचाया';
  }

  @override
  String get share => 'शेयर';

  @override
  String get shareOrSave => 'शेयर या सेव…';

  @override
  String get compareVideos => 'तुलना';

  @override
  String get originalVideo => 'पहले';

  @override
  String get compressedVideo => 'बाद में';

  @override
  String get hevcFallbackNotice =>
      'HEVC नहीं मिला, इसलिए वीडियो H.264 में सेव हुआ';

  @override
  String get videoPreviewUnavailable => 'प्रीव्यू उपलब्ध नहीं';

  @override
  String get save => 'सेव';

  @override
  String get saved => 'सेव हुआ';

  @override
  String get holdToDeleteOriginals => 'मूल हटाने के लिए बटन दबाए रखें';

  @override
  String get failedToShare => 'वीडियो शेयर नहीं हुए। फिर कोशिश करें';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return '$saved वीडियो सेव, $deleted मूल हटाए';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'वीडियो सेव हुए, पर कुछ मूल नहीं हटे: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'वीडियो कुछ समस्याओं के साथ सेव हुए: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'कुछ गैलरी मेटाडेटा कॉपी नहीं हुआ';

  @override
  String get originalDeletionFailed => 'कुछ मूल नहीं हटे';

  @override
  String get waiting => 'इंतज़ार';

  @override
  String get failed => 'असफल';

  @override
  String videoProgress(int current, int total) {
    return 'वीडियो $current / $total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '$total में से $completed वीडियो कंप्रेस्ड';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वीडियो सेव करें',
      one: '1 वीडियो सेव करें',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वीडियो गैलरी में सेव',
      one: '1 वीडियो गैलरी में सेव',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => 'वीडियो सेव नहीं हुए। फिर कोशिश करें';

  @override
  String get photoAppPromptTitle => 'फ़ोटो भी संपीड़ित करें?';

  @override
  String get photoAppDescription => 'सीधे अपने फ़ोन पर फ़ोटो का आकार कम करें';
}
