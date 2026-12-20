// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class STr extends S {
  STr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'khlebobul tarafından';

  @override
  String get skip => 'atla';

  @override
  String get next => 'ileri';

  @override
  String get getStarted => 'başla';

  @override
  String get onboardingPickTitle => 'videoları seç';

  @override
  String get onboardingPickDescription =>
      'bir veya birden fazla video seç. minimo yerel dosyalarla çalışır ve orijinalleri değiştirmez';

  @override
  String get onboardingQualityTitle => 'neyin değişeceğini seç';

  @override
  String get onboardingQualityDescription =>
      'bir kalite ön ayarı seç veya çözünürlük ile sesi elle ayarla';

  @override
  String get onboardingSaveTitle => 'varsayılan olarak gizli';

  @override
  String get onboardingSaveDescription =>
      'sıkıştırma cihazında gerçekleşir. videolar hiçbir yere yüklenmez; sonucu beğendiğinde daha küçük kopyayı kaydet';

  @override
  String get todo => 'YAKINDA';

  @override
  String get about => 'hakkında';

  @override
  String get aboutStory =>
      'minimo (video) basit bir sorundan doğdu.\n\nbu proje, herkesin videoları doğrudan mobil cihazında kolayca ve ücretsiz sıkıştırmasını, depolama alanından tasarruf etmesini ve önemli anları saklamasını sağlar.';

  @override
  String get howCompressionWorksTitle => 'video nasıl küçülür';

  @override
  String get howCompressionWorksBody =>
      'minimo videonun yeni bir kopyasını oluşturur ve onu daha verimli saklar. bit hızını düşürebilir, görüntü boyutunu azaltabilir veya seçersen sesi kaldırabilir.\n\ndaha düşük bit hızı, fark edilmesi zor küçük ayrıntıları azaltır. daha düşük çözünürlük, her karede daha az piksel demektir. ikisi de dosya boyutunu azaltır.\n\norijinal video değişmez ve sıkıştırma cihazında gerçekleşir.';

  @override
  String get openSourceNote =>
      'minimo (video) açık kaynaklıdır. kodu incele, projeyi takip et veya iletişime geç';

  @override
  String get rateTheApp => 'uygulamayı değerlendir';

  @override
  String get shareWithFriends => 'arkadaşlarla paylaş';

  @override
  String get reportBug => 'hata bildir';

  @override
  String get bugReportBody =>
      'Ne olduğunu ve hatanın nasıl yeniden oluşturulabileceğini açıklayın.';

  @override
  String shareAppText(String url) {
    return 'telefonundaki videoları küçülten basit uygulama minimo (video)\'yu dene: $url';
  }

  @override
  String changelogTitle(String version) {
    return '$version sürümündeki yenilikler';
  }

  @override
  String get changelogSubtitle =>
      'henüz görmediğin güncellemelerdeki değişiklikler';

  @override
  String get changelogDone => 'anladım';

  @override
  String get projectWebsite => 'proje web sitesi';

  @override
  String get githubRepository => 'github deposu';

  @override
  String get githubStarPrompt =>
      'GitHub’da bir yıldız vererek minimo’yu destekleyin';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'web sitem';

  @override
  String get myOtherApps => 'diğer uygulamalarım';

  @override
  String get emailCopied => 'e-posta kopyalandı';

  @override
  String get settings => 'ayarlar';

  @override
  String get statistics => 'istatistikler';

  @override
  String get videosCompressedStat => 'sıkıştırılan videolar';

  @override
  String get spaceSavedStat => 'kazanılan alan';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'minimo (video) ile sonuçlarım 🎬\nSıkıştırılan video: $count\nKazanılan alan: $size\n\nminimo’yu dene ve telefonunda yer aç: $url';
  }

  @override
  String get failedToShareStatistics =>
      'istatistikler paylaşılamadı. tekrar dene';

  @override
  String get statisticsSinceVersion =>
      'istatistikler eksik olabilir: yalnızca cihazda saklanır ve 1.0.8 sürümünden beri toplanır.';

  @override
  String addPrefix(String prefix) {
    return '\"$prefix\" önekini ekle';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'orijinal dosya adının önüne \"$prefix\" ekler. kapatıldığında orijinal ad korunur';
  }

  @override
  String get showOverheatWarning => 'aşırı ısınma uyarısını göster';

  @override
  String get showOverheatWarningDescription =>
      'cihaz yavaşlayabileceğinde sıkıştırma sırasında küçük bir bildirim gösterir';

  @override
  String get saveVideosToAlbum => 'videoları albüme kaydet';

  @override
  String saveVideosToAlbumDescription(String album) {
    return 'sıkıştırılmış videoları son kaydedilenler yerine $album albümüne kaydeder';
  }

  @override
  String get saveOptionsTitle => 'nasıl kaydedilsin';

  @override
  String get saveAsNew => 'yeni olarak kaydet';

  @override
  String get saveAsNewDescription =>
      'orijinali koru ve galeriye yeni bir video kaydet';

  @override
  String get saveBesideOriginal => 'orijinalin yanına kaydet';

  @override
  String get saveBesideOriginalDescription =>
      'orijinali koru, tarihini ve meta verilerini kopyala';

  @override
  String get replaceOriginal => 'orijinali değiştir';

  @override
  String get replaceOriginalDescription =>
      'orijinal videonun tarihini ve desteklenen meta verilerini korur. Fotoğraflar, orijinali silmeden önce onay ister';

  @override
  String get preventScreenSleep => 'ekranı açık tut';

  @override
  String get preventScreenSleepDescription =>
      'videolar yüklenirken veya sıkıştırılırken ekranın uykuya geçmesini engeller';

  @override
  String get clearCache => 'önbelleği temizle';

  @override
  String get clearCacheDescription =>
      'geçici uygulama dosyalarını kaldırır. galeriye kaydedilen videolar değişmez';

  @override
  String get holdToClearCache => 'önbelleği temizlemek için düğmeyi basılı tut';

  @override
  String get cacheCleared => 'önbellek temizlendi';

  @override
  String get cacheClearFailed => 'önbellek temizlenemedi';

  @override
  String get language => 'dil';

  @override
  String get languageDescription => 'uygulamanın dilini seç';

  @override
  String get darkTheme => 'koyu tema';

  @override
  String get darkThemeDescription => 'koyu görünümü kullan';

  @override
  String get system => 'sistem';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning => 'cihazın ısınırsa sıkıştırma yavaşlayabilir';

  @override
  String get iosBackgroundCompressionWarning =>
      'sıkıştırma sırasında minimo\'yu açık tut. ayrılırsan geri döndüğünde mevcut video yeniden başlar';

  @override
  String get targetSize => 'hedef boyut';

  @override
  String get perVideo => 'video başına sınır';

  @override
  String skipWithinLimit(int count, int total) {
    return '$total videodan zaten sınır içinde olan $count tanesi atlanacak.';
  }

  @override
  String get allWithinLimit =>
      'tüm videolar zaten sınır içinde. sıkıştırmak için sınırı düşür.';

  @override
  String get smallerTarget => 'daha küçük bir boyut girin';

  @override
  String get targetUnreachable =>
      'video sınıra sığmadı. daha büyük bir boyut seçin.';

  @override
  String get positiveTarget => 'pozitif bir değer girin';

  @override
  String get quality => 'kalite';

  @override
  String get resolution => 'çözünürlük';

  @override
  String get high => 'yüksek';

  @override
  String get good => 'iyi';

  @override
  String get medium => 'orta';

  @override
  String get low => 'düşük';

  @override
  String get small => 'küçük';

  @override
  String get resolutionDescription =>
      'en fazla alan tasarrufu için boyutları azalt';

  @override
  String get videoBitrate => 'video bit hızı';

  @override
  String get videoBitrateDescription =>
      'hedef bit hızı belirle veya kalite ön ayarının seçmesine izin ver';

  @override
  String get automatic => 'otomatik';

  @override
  String get frameRate => 'kare hızı';

  @override
  String get frameRateDescription =>
      'çıkış kare sayısını sınırlar; daha düşük kaynak hızları değişmez';

  @override
  String get codec => 'kodek';

  @override
  String get codecDescription =>
      'H.264 her yerde çalışır; HEVC daha küçük olabilir ancak H.264\'e geri dönebilir';

  @override
  String get audio => 'ses';

  @override
  String get audioDescription =>
      'orijinal sesi koru veya daha fazla alan kazanmak için kaldır';

  @override
  String get stereo => 'stereo';

  @override
  String get noAudio => 'sessiz';

  @override
  String get original => 'orijinal';

  @override
  String get compressed => 'sıkıştırılmış';

  @override
  String get simpleOptions => 'basit';

  @override
  String get advancedOptions => 'gelişmiş';

  @override
  String get balanced => 'dengeli';

  @override
  String get qualityPresetDescription => 'en fazla ayrıntıyı korur';

  @override
  String get balancedPresetDescription => 'dengeli görünümle daha küçük dosya';

  @override
  String get smallerPresetDescription => 'en küçük dosyayı oluşturur';

  @override
  String get onDeviceOpenSource => 'cihazda işlenir • açık kaynak';

  @override
  String get keepsOriginalWhenSavingsLow =>
      'tasarruf %10\'dan azsa orijinali korur';

  @override
  String get bitrateReducedDescription =>
      'alan kazanmak için bit hızı azaltılacak';

  @override
  String get resolutionReducedHdDescription => 'çözünürlük hd\'ye düşürülecek';

  @override
  String get resolutionReducedSdDescription => 'çözünürlük sd\'ye düşürülecek';

  @override
  String get better => 'daha iyi';

  @override
  String get smaller => 'daha küçük';

  @override
  String get noSavingsHint =>
      'başka bir mod dene — bu seçenek boyutu küçültmeyecek';

  @override
  String get compress => 'sıkıştır';

  @override
  String get compressing => 'sıkıştırılıyor...';

  @override
  String get cancel => 'iptal';

  @override
  String get holdToCancelCompression =>
      'sıkıştırmayı iptal etmek için düğmeyi basılı tut';

  @override
  String get compressionCancelled => 'sıkıştırma iptal edildi';

  @override
  String get unsavedResultsTitle => 'videolar kaydedilmedi';

  @override
  String get unsavedResultsMessage =>
      'sıkıştırılmış videoları kaydetmeden çıkılsın mı?';

  @override
  String get leaveWithoutSaving => 'kaydetmeden çık';

  @override
  String get stay => 'kal';

  @override
  String get loadingExitTitle => 'videolar hâlâ yükleniyor';

  @override
  String get loadingExitMessage =>
      'seçilen videolar hâlâ yüklenirken çıkılsın mı?';

  @override
  String get leave => 'çık';

  @override
  String get estimatingTimeRemaining => 'kalan süre hesaplanıyor...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'yaklaşık $count saniye kaldı',
      one: 'yaklaşık 1 saniye kaldı',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'yaklaşık $count dakika kaldı',
      one: 'yaklaşık 1 dakika kaldı',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'galeriden';

  @override
  String get pickFromFiles => 'dosyalardan';

  @override
  String get loadingVideos => 'videolar içe aktarılıyor...';

  @override
  String get loadingManyVideosHint =>
      'bulut depolamadan indirme veya büyük dosyaları kopyalama daha uzun sürebilir';

  @override
  String get keepHdrHint =>
      'HDR videolar, desteklendiğinde HDR’yi korumak için HEVC kullanır. Aksi halde SDR’ye dönüştürülür.';

  @override
  String get hdrToSdrHint =>
      'HDR video SDR\'ye dönüştürülecek — renkler biraz değişebilir';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => 'bir video dosyası seç';

  @override
  String get compressionComplete => 'sıkıştırma tamamlandı';

  @override
  String get compressionCompleted => 'sıkıştırma tamamlandı';

  @override
  String get compressionFailed => 'sıkıştırma başarısız';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return 'yetersiz alan. yaklaşık $needed MB gerekiyor, $available MB kullanılabilir.';
  }

  @override
  String get compressionUnsupported =>
      'video biçimi veya codec desteklenmiyor.';

  @override
  String get compressionUnreadable => 'video okunamadı.';

  @override
  String get compressionFailedDescription =>
      'bu video sıkıştırılamadı. tekrar dene veya başka bir video seç.';

  @override
  String get alreadyOptimized => 'zaten optimize edilmiş';

  @override
  String get alreadyOptimizedDescription =>
      'bu video zaten küçük. daha düşük kaliteyi dene veya başka bir video seç.';

  @override
  String get tryAgain => 'tekrar dene';

  @override
  String youSavedSize(String size) {
    return '$size tasarruf ettin';
  }

  @override
  String get share => 'paylaş';

  @override
  String get shareOrSave => 'paylaş veya şuraya kaydet…';

  @override
  String get compareVideos => 'karşılaştır';

  @override
  String get originalVideo => 'önce';

  @override
  String get compressedVideo => 'sonra';

  @override
  String get hevcFallbackNotice =>
      'HEVC kullanılamadığı için bu video H.264 olarak kaydedildi';

  @override
  String get videoPreviewUnavailable => 'önizleme kullanılamıyor';

  @override
  String get save => 'kaydet';

  @override
  String get saved => 'kaydedildi';

  @override
  String get holdToDeleteOriginals =>
      'orijinalleri silmek için düğmeyi basılı tut';

  @override
  String get failedToShare => 'videolar paylaşılamadı. tekrar dene';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return '$saved video kaydedildi ve $deleted orijinal silindi';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'videolar kaydedildi ancak bazı orijinaller silinemedi: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'videolar bazı sorunlarla kaydedildi: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'bazı galeri meta verileri kopyalanamadı';

  @override
  String get originalDeletionFailed => 'bazı orijinaller silinemedi';

  @override
  String get waiting => 'bekliyor';

  @override
  String get failed => 'başarısız';

  @override
  String videoProgress(int current, int total) {
    return 'video $current/$total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '$total videodan $completed tanesi sıkıştırıldı';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videoyu kaydet',
      one: '1 videoyu kaydet',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count video galeriye kaydedildi',
      one: '1 video galeriye kaydedildi',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => 'videolar kaydedilemedi. tekrar dene';

  @override
  String get photoAppPromptTitle => 'fotoğrafları da sıkıştırın mı?';

  @override
  String get photoAppDescription =>
      'fotoğrafları doğrudan telefonunuzda küçültün';
}
