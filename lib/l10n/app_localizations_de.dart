// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SDe extends S {
  SDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'von khlebobul';

  @override
  String get skip => 'überspringen';

  @override
  String get next => 'weiter';

  @override
  String get getStarted => 'loslegen';

  @override
  String get onboardingPickTitle => 'videos auswählen';

  @override
  String get onboardingPickDescription =>
      'wähle ein oder mehrere videos. minimo arbeitet mit lokalen dateien und lässt die originale unverändert';

  @override
  String get onboardingQualityTitle => 'änderungen auswählen';

  @override
  String get onboardingQualityDescription =>
      'wähle eine qualitätsstufe oder passe auflösung und audio manuell an';

  @override
  String get onboardingSaveTitle => 'standardmäßig privat';

  @override
  String get onboardingSaveDescription =>
      'die komprimierung erfolgt auf deinem gerät. videos werden nirgendwo hochgeladen; speichere die kleinere kopie, wenn dir das ergebnis gefällt';

  @override
  String get todo => 'DEMNÄCHST';

  @override
  String get about => 'über die app';

  @override
  String get aboutStory =>
      'minimo (video) entstand aus einer einfachen frustration.\n\ndieses projekt bietet allen eine bequeme und kostenlose möglichkeit, videos direkt auf einem mobilgerät zu komprimieren, speicherplatz zu sparen und wichtige momente zu bewahren.';

  @override
  String get howCompressionWorksTitle => 'wie videos kleiner werden';

  @override
  String get howCompressionWorksBody =>
      'minimo erstellt eine neue kopie deines videos und speichert sie effizienter. bitrate und bildgröße können reduziert oder der ton entfernt werden.\n\neine niedrigere bitrate behält weniger kleine, kaum sichtbare details. eine niedrigere auflösung bedeutet weniger pixel pro bild. beides reduziert die dateigröße.\n\ndas original bleibt unverändert und die komprimierung erfolgt auf deinem gerät.';

  @override
  String get openSourceNote =>
      'minimo (video) ist open source. entdecke den code, folge dem projekt oder nimm kontakt auf';

  @override
  String get rateTheApp => 'app bewerten';

  @override
  String get shareWithFriends => 'mit freunden teilen';

  @override
  String get reportBug => 'fehler melden';

  @override
  String get bugReportBody =>
      'Beschreibe, was passiert ist und wie sich der Fehler reproduzieren lässt.';

  @override
  String shareAppText(String url) {
    return 'probiere minimo (video) – eine einfache app, die videos auf deinem handy verkleinert: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'neu in $version';
  }

  @override
  String get changelogSubtitle =>
      'änderungen aus updates, die du noch nicht gesehen hast';

  @override
  String get changelogDone => 'verstanden';

  @override
  String get projectWebsite => 'projektwebsite';

  @override
  String get githubRepository => 'github-repository';

  @override
  String get githubStarPrompt =>
      'Unterstütze minimo mit einem Stern auf GitHub';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'meine website';

  @override
  String get myOtherApps => 'meine anderen apps';

  @override
  String get emailCopied => 'e-mail kopiert';

  @override
  String get settings => 'einstellungen';

  @override
  String get statistics => 'statistik';

  @override
  String get videosCompressedStat => 'videos komprimiert';

  @override
  String get spaceSavedStat => 'speicher gespart';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'Meine Ergebnisse mit minimo (video) 🎬\nKomprimierte Videos: $count\nGesparter Speicherplatz: $size\n\nProbiere minimo aus und schaffe Platz auf deinem Handy: $url';
  }

  @override
  String get failedToShareStatistics =>
      'statistik konnte nicht geteilt werden. versuche es erneut';

  @override
  String get statisticsSinceVersion =>
      'die Statistik kann unvollständig sein: sie wird lokal gespeichert und erst seit Version 1.0.8 erfasst.';

  @override
  String addPrefix(String prefix) {
    return 'präfix \"$prefix\" hinzufügen';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'fügt \"$prefix\" vor dem ursprünglichen dateinamen ein. deaktivieren behält den originalnamen';
  }

  @override
  String get showOverheatWarning => 'überhitzungswarnung anzeigen';

  @override
  String get showOverheatWarningDescription =>
      'zeigt während der komprimierung einen kleinen hinweis, wenn das gerät langsamer werden kann';

  @override
  String get saveVideosToAlbum => 'videos in album speichern';

  @override
  String saveVideosToAlbumDescription(String album) {
    return 'speichert komprimierte videos im album $album statt unter den zuletzt gespeicherten';
  }

  @override
  String get saveOptionsTitle => 'speicherart';

  @override
  String get saveAsNew => 'als neu speichern';

  @override
  String get saveAsNewDescription =>
      'original behalten und ein neues galerievideo speichern';

  @override
  String get saveBesideOriginal => 'neben original speichern';

  @override
  String get saveBesideOriginalDescription =>
      'original behalten und datum sowie metadaten kopieren';

  @override
  String get replaceOriginal => 'original ersetzen';

  @override
  String get replaceOriginalDescription =>
      'behält das Aufnahmedatum und unterstützte Metadaten bei. Fotos fragt vor dem Löschen des Originals nach';

  @override
  String get preventScreenSleep => 'bildschirm aktiv halten';

  @override
  String get preventScreenSleepDescription =>
      'verhindert den ruhezustand des bildschirms, während videos geladen oder komprimiert werden';

  @override
  String get clearCache => 'cache leeren';

  @override
  String get clearCacheDescription =>
      'entfernt temporäre app-dateien. gespeicherte galerievideos bleiben erhalten';

  @override
  String get holdToClearCache => 'taste halten, um den cache zu leeren';

  @override
  String get cacheCleared => 'cache geleert';

  @override
  String get cacheClearFailed => 'cache konnte nicht geleert werden';

  @override
  String get language => 'sprache';

  @override
  String get languageDescription => 'sprache der app auswählen';

  @override
  String get darkTheme => 'dunkles design';

  @override
  String get darkThemeDescription => 'dunkle darstellung verwenden';

  @override
  String get system => 'system';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'die komprimierung kann langsamer werden, wenn dein gerät heiß wird';

  @override
  String get iosBackgroundCompressionWarning =>
      'minimo während der komprimierung geöffnet lassen. beim verlassen startet das aktuelle video nach der rückkehr neu';

  @override
  String get targetSize => 'zielgröße';

  @override
  String get perVideo => 'Limit pro Video';

  @override
  String skipWithinLimit(int count, int total) {
    return 'wir überspringen $count von $total Videos, die das Limit bereits einhalten.';
  }

  @override
  String get allWithinLimit =>
      'alle Videos liegen bereits im Limit. wähle zum Komprimieren ein kleineres Limit.';

  @override
  String get smallerTarget => 'kleinere Größe wählen';

  @override
  String get targetUnreachable =>
      'das Video ist zu groß für dieses Limit. wähle eine größere Zielgröße.';

  @override
  String get positiveTarget => 'Größe über null eingeben';

  @override
  String get quality => 'qualität';

  @override
  String get resolution => 'auflösung';

  @override
  String get high => 'hoch';

  @override
  String get good => 'gut';

  @override
  String get medium => 'mittel';

  @override
  String get low => 'niedrig';

  @override
  String get small => 'klein';

  @override
  String get resolutionDescription =>
      'abmessungen für die größte platzersparnis reduzieren';

  @override
  String get videoBitrate => 'video-bitrate';

  @override
  String get videoBitrateDescription =>
      'ziel-bitrate festlegen oder von der qualitätsstufe wählen lassen';

  @override
  String get automatic => 'auto';

  @override
  String get frameRate => 'bildrate';

  @override
  String get frameRateDescription =>
      'begrenzt ausgabebilder pro sekunde; niedrigere quellraten bleiben unverändert';

  @override
  String get codec => 'codec';

  @override
  String get codecDescription =>
      'H.264 funktioniert überall; HEVC kann kleiner sein, aber auf H.264 zurückfallen';

  @override
  String get audio => 'audio';

  @override
  String get audioDescription =>
      'originalton behalten oder für mehr ersparnis entfernen';

  @override
  String get stereo => 'stereo';

  @override
  String get noAudio => 'ohne audio';

  @override
  String get original => 'original';

  @override
  String get compressed => 'komprimiert';

  @override
  String get simpleOptions => 'einfach';

  @override
  String get advancedOptions => 'erweitert';

  @override
  String get balanced => 'ausgewogen';

  @override
  String get qualityPresetDescription => 'behält die meisten Details';

  @override
  String get balancedPresetDescription =>
      'kleinere Datei mit ausgewogenem Bild';

  @override
  String get smallerPresetDescription => 'erstellt die kleinste Datei';

  @override
  String get onDeviceOpenSource => 'auf dem Gerät • Open Source';

  @override
  String get keepsOriginalWhenSavingsLow =>
      'behält das Original bei weniger als 10 % Ersparnis';

  @override
  String get bitrateReducedDescription =>
      'die bitrate wird reduziert, um platz zu sparen';

  @override
  String get resolutionReducedHdDescription =>
      'die auflösung wird auf hd reduziert';

  @override
  String get resolutionReducedSdDescription =>
      'die auflösung wird auf sd reduziert';

  @override
  String get better => 'besser';

  @override
  String get smaller => 'kleiner';

  @override
  String get noSavingsHint =>
      'versuche einen anderen modus – dieser verkleinert die datei nicht';

  @override
  String get compress => 'komprimieren';

  @override
  String get compressing => 'wird komprimiert...';

  @override
  String get cancel => 'abbrechen';

  @override
  String get holdToCancelCompression =>
      'taste halten, um die komprimierung abzubrechen';

  @override
  String get compressionCancelled => 'komprimierung abgebrochen';

  @override
  String get unsavedResultsTitle => 'videos nicht gespeichert';

  @override
  String get unsavedResultsMessage =>
      'ohne speichern der komprimierten videos verlassen?';

  @override
  String get leaveWithoutSaving => 'ohne speichern verlassen';

  @override
  String get stay => 'bleiben';

  @override
  String get loadingExitTitle => 'videos werden noch geladen';

  @override
  String get loadingExitMessage =>
      'verlassen, während die ausgewählten videos noch geladen werden?';

  @override
  String get leave => 'verlassen';

  @override
  String get estimatingTimeRemaining => 'restzeit wird geschätzt...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'noch etwa $count sekunden',
      one: 'noch etwa 1 sekunde',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'noch etwa $count minuten',
      one: 'noch etwa 1 minute',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'aus galerie';

  @override
  String get pickFromFiles => 'aus dateien';

  @override
  String get loadingVideos => 'videos werden importiert...';

  @override
  String get loadingManyVideosHint =>
      'downloads aus cloudspeichern oder das kopieren großer dateien können länger dauern';

  @override
  String get keepHdrHint =>
      'HDR-Videos nutzen HEVC, um HDR nach Möglichkeit zu erhalten. Andernfalls werden sie in SDR umgewandelt.';

  @override
  String get hdrToSdrHint =>
      'HDR-videos werden in SDR umgewandelt – farben können leicht abweichen';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => 'videodatei auswählen';

  @override
  String get compressionComplete => 'komprimierung abgeschlossen';

  @override
  String get compressionCompleted => 'komprimierung abgeschlossen';

  @override
  String get compressionFailed => 'komprimierung fehlgeschlagen';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return 'nicht genug Speicherplatz. ca. $needed MB benötigt, $available MB verfügbar.';
  }

  @override
  String get compressionUnsupported =>
      'Videoformat oder Codec nicht unterstützt.';

  @override
  String get compressionUnreadable => 'Video konnte nicht gelesen werden.';

  @override
  String get compressionFailedDescription =>
      'dieses video konnte nicht komprimiert werden. versuche es erneut oder wähle ein anderes.';

  @override
  String get alreadyOptimized => 'bereits optimiert';

  @override
  String get alreadyOptimizedDescription =>
      'dieses video ist bereits klein. versuche eine niedrigere qualität oder ein anderes video.';

  @override
  String get tryAgain => 'erneut versuchen';

  @override
  String youSavedSize(String size) {
    return 'du hast $size gespart';
  }

  @override
  String get share => 'teilen';

  @override
  String get shareOrSave => 'teilen oder speichern unter…';

  @override
  String get compareVideos => 'vergleichen';

  @override
  String get originalVideo => 'vorher';

  @override
  String get compressedVideo => 'nachher';

  @override
  String get hevcFallbackNotice =>
      'HEVC war nicht verfügbar, daher wurde dieses video als H.264 gespeichert';

  @override
  String get videoPreviewUnavailable => 'vorschau nicht verfügbar';

  @override
  String get save => 'speichern';

  @override
  String get saved => 'gespeichert';

  @override
  String get holdToDeleteOriginals => 'taste halten, um originale zu löschen';

  @override
  String get failedToShare =>
      'videos konnten nicht geteilt werden. versuche es erneut';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return '$saved video(s) gespeichert und $deleted original(e) gelöscht';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'videos gespeichert, aber einige originale konnten nicht gelöscht werden: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'videos mit einigen problemen gespeichert: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'einige galeriemetadaten konnten nicht kopiert werden';

  @override
  String get originalDeletionFailed =>
      'einige originale konnten nicht gelöscht werden';

  @override
  String get waiting => 'wartet';

  @override
  String get failed => 'fehlgeschlagen';

  @override
  String videoProgress(int current, int total) {
    return 'video $current von $total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '$completed von $total videos komprimiert';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos speichern',
      one: '1 video speichern',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos in galerie gespeichert',
      one: '1 video in galerie gespeichert',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave =>
      'videos konnten nicht gespeichert werden. versuche es erneut';

  @override
  String get photoAppPromptTitle => 'auch fotos komprimieren?';

  @override
  String get photoAppDescription =>
      'fotos direkt auf dem smartphone verkleinern';
}
