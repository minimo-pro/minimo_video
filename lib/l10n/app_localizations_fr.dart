// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class SFr extends S {
  SFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'par khlebobul';

  @override
  String get skip => 'passer';

  @override
  String get next => 'suivant';

  @override
  String get getStarted => 'commencer';

  @override
  String get onboardingPickTitle => 'choisissez des vidéos';

  @override
  String get onboardingPickDescription =>
      'choisissez une ou plusieurs vidéos. minimo utilise les fichiers locaux et ne modifie pas les originaux';

  @override
  String get onboardingQualityTitle => 'choisissez les modifications';

  @override
  String get onboardingQualityDescription =>
      'choisissez un niveau de qualité ou réglez manuellement la résolution et l\'audio';

  @override
  String get onboardingSaveTitle => 'privé par défaut';

  @override
  String get onboardingSaveDescription =>
      'la compression s\'effectue sur votre appareil. les vidéos ne sont envoyées nulle part ; enregistrez la copie réduite si le résultat vous convient';

  @override
  String get todo => 'BIENTÔT';

  @override
  String get about => 'à propos';

  @override
  String get aboutStory =>
      'minimo (video) est né d\'une frustration toute simple.\n\nce projet offre à tous un moyen pratique et gratuit de compresser des vidéos directement sur un appareil mobile, d\'économiser de l\'espace et de conserver les moments importants.';

  @override
  String get howCompressionWorksTitle => 'comment la vidéo devient plus petite';

  @override
  String get howCompressionWorksBody =>
      'minimo crée une nouvelle copie de votre vidéo et la stocke plus efficacement. il peut réduire le débit, la taille de l\'image ou supprimer l\'audio selon votre choix.\n\nun débit plus faible conserve moins de petits détails difficiles à remarquer. une résolution plus faible signifie moins de pixels par image. les deux réduisent la taille du fichier.\n\nl\'original reste intact et la compression s\'effectue sur votre appareil.';

  @override
  String get openSourceNote =>
      'minimo (video) est open source. explorez le code, suivez le projet ou contactez-moi';

  @override
  String get rateTheApp => 'noter l\'app';

  @override
  String get shareWithFriends => 'partager avec des amis';

  @override
  String get reportBug => 'signaler un bug';

  @override
  String get bugReportBody =>
      'Décrivez ce qui s’est passé et comment reproduire le problème.';

  @override
  String shareAppText(String url) {
    return 'essayez minimo (video), une app simple pour réduire les vidéos sur votre téléphone : $url';
  }

  @override
  String changelogTitle(String version) {
    return 'nouveautés de $version';
  }

  @override
  String get changelogSubtitle =>
      'modifications des mises à jour que vous n\'avez pas encore vues';

  @override
  String get changelogDone => 'compris';

  @override
  String get projectWebsite => 'site du projet';

  @override
  String get githubRepository => 'dépôt github';

  @override
  String get githubStarPrompt => 'Soutenez minimo avec une étoile sur GitHub';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'mon site';

  @override
  String get myOtherApps => 'mes autres apps';

  @override
  String get emailCopied => 'e-mail copié';

  @override
  String get settings => 'réglages';

  @override
  String get statistics => 'statistiques';

  @override
  String get videosCompressedStat => 'vidéos compressées';

  @override
  String get spaceSavedStat => 'espace économisé';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'Mes résultats avec minimo (video) 🎬\nVidéos compressées : $count\nEspace économisé : $size\n\nEssaie minimo et libère de l’espace sur ton téléphone : $url';
  }

  @override
  String get failedToShareStatistics =>
      'impossible de partager les statistiques. réessaie';

  @override
  String get statisticsSinceVersion =>
      'les statistiques peuvent être incomplètes : elles sont stockées localement et collectées uniquement depuis la version 1.0.8.';

  @override
  String addPrefix(String prefix) {
    return 'ajouter le préfixe \"$prefix\"';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'ajoute \"$prefix\" avant le nom d\'origine. la désactivation conserve le nom d\'origine';
  }

  @override
  String get showOverheatWarning => 'afficher l\'avertissement de surchauffe';

  @override
  String get showOverheatWarningDescription =>
      'affiche une petite alerte pendant la compression si l\'appareil risque de ralentir';

  @override
  String get saveVideosToAlbum => 'enregistrer dans un album';

  @override
  String saveVideosToAlbumDescription(String album) {
    return 'enregistre les vidéos compressées dans l\'album $album plutôt que dans les ajouts récents';
  }

  @override
  String get saveOptionsTitle => 'méthode d\'enregistrement';

  @override
  String get saveAsNew => 'enregistrer comme nouvelle';

  @override
  String get saveAsNewDescription =>
      'conserver l\'original et enregistrer une nouvelle vidéo dans la galerie';

  @override
  String get saveBesideOriginal => 'enregistrer avec l\'original';

  @override
  String get saveBesideOriginalDescription =>
      'conserver l\'original et copier sa date et ses métadonnées';

  @override
  String get replaceOriginal => 'remplacer l\'original';

  @override
  String get replaceOriginalDescription =>
      'conserve la date et les métadonnées prises en charge. Photos demandera confirmation avant de supprimer l’original';

  @override
  String get preventScreenSleep => 'garder l\'écran allumé';

  @override
  String get preventScreenSleepDescription =>
      'empêche l\'écran de s\'éteindre pendant le chargement ou la compression';

  @override
  String get clearCache => 'vider le cache';

  @override
  String get clearCacheDescription =>
      'supprime les fichiers temporaires de l\'app. les vidéos enregistrées dans la galerie restent intactes';

  @override
  String get holdToClearCache => 'maintenez le bouton pour vider le cache';

  @override
  String get cacheCleared => 'cache vidé';

  @override
  String get cacheClearFailed => 'impossible de vider le cache';

  @override
  String get language => 'langue';

  @override
  String get languageDescription => 'choisissez la langue de l\'app';

  @override
  String get darkTheme => 'thème sombre';

  @override
  String get darkThemeDescription => 'utiliser l\'apparence sombre';

  @override
  String get system => 'système';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'la compression peut ralentir si votre appareil chauffe';

  @override
  String get iosBackgroundCompressionWarning =>
      'gardez minimo ouvert pendant la compression. si vous quittez l\'app, la vidéo en cours redémarrera à votre retour';

  @override
  String get targetSize => 'taille cible';

  @override
  String get perVideo => 'limite par vidéo';

  @override
  String skipWithinLimit(int count, int total) {
    return 'vidéos ignorées car déjà dans la limite : $count sur $total.';
  }

  @override
  String get allWithinLimit =>
      'toutes les vidéos respectent déjà la limite. réduisez-la pour les compresser.';

  @override
  String get smallerTarget => 'indiquez une taille inférieure';

  @override
  String get targetUnreachable =>
      'impossible de respecter la limite. choisissez une taille plus grande.';

  @override
  String get positiveTarget => 'indiquez une taille positive';

  @override
  String get quality => 'qualité';

  @override
  String get resolution => 'résolution';

  @override
  String get high => 'haute';

  @override
  String get good => 'bonne';

  @override
  String get medium => 'moyenne';

  @override
  String get low => 'basse';

  @override
  String get small => 'petite';

  @override
  String get resolutionDescription =>
      'réduisez les dimensions pour gagner le plus d\'espace';

  @override
  String get videoBitrate => 'débit vidéo';

  @override
  String get videoBitrateDescription =>
      'définissez un débit cible ou laissez le niveau de qualité le choisir';

  @override
  String get automatic => 'auto';

  @override
  String get frameRate => 'fréquence d\'images';

  @override
  String get frameRateDescription =>
      'limite le nombre d\'images par seconde en sortie ; les sources plus lentes restent inchangées';

  @override
  String get codec => 'codec';

  @override
  String get codecDescription =>
      'H.264 fonctionne partout ; HEVC peut être plus compact mais revenir à H.264';

  @override
  String get audio => 'audio';

  @override
  String get audioDescription =>
      'conservez l\'audio d\'origine ou supprimez-le pour gagner plus d\'espace';

  @override
  String get stereo => 'stéréo';

  @override
  String get noAudio => 'sans audio';

  @override
  String get original => 'original';

  @override
  String get compressed => 'compressé';

  @override
  String get simpleOptions => 'simple';

  @override
  String get advancedOptions => 'avancé';

  @override
  String get balanced => 'équilibré';

  @override
  String get qualityPresetDescription => 'conserve le plus de détails';

  @override
  String get balancedPresetDescription => 'fichier plus petit, rendu équilibré';

  @override
  String get smallerPresetDescription => 'crée le fichier le plus petit';

  @override
  String get onDeviceOpenSource => 'sur l’appareil • open source';

  @override
  String get keepsOriginalWhenSavingsLow =>
      'conserve l’original si le gain est inférieur à 10 %';

  @override
  String get bitrateReducedDescription =>
      'le débit sera réduit pour gagner de l\'espace';

  @override
  String get resolutionReducedHdDescription =>
      'la résolution sera réduite en hd';

  @override
  String get resolutionReducedSdDescription =>
      'la résolution sera réduite en sd';

  @override
  String get better => 'meilleure';

  @override
  String get smaller => 'plus petite';

  @override
  String get noSavingsHint =>
      'essayez un autre mode — celui-ci ne réduira pas la taille';

  @override
  String get compress => 'compresser';

  @override
  String get compressing => 'compression...';

  @override
  String get cancel => 'annuler';

  @override
  String get holdToCancelCompression =>
      'maintenez le bouton pour annuler la compression';

  @override
  String get compressionCancelled => 'compression annulée';

  @override
  String get unsavedResultsTitle => 'vidéos non enregistrées';

  @override
  String get unsavedResultsMessage =>
      'quitter sans enregistrer les vidéos compressées ?';

  @override
  String get leaveWithoutSaving => 'quitter sans enregistrer';

  @override
  String get stay => 'rester';

  @override
  String get loadingExitTitle =>
      'les vidéos sont encore en cours de chargement';

  @override
  String get loadingExitMessage =>
      'quitter pendant le chargement des vidéos sélectionnées ?';

  @override
  String get leave => 'quitter';

  @override
  String get estimatingTimeRemaining => 'estimation du temps restant...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'environ $count secondes restantes',
      one: 'environ 1 seconde restante',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'environ $count minutes restantes',
      one: 'environ 1 minute restante',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'depuis la galerie';

  @override
  String get pickFromFiles => 'depuis les fichiers';

  @override
  String get loadingVideos => 'importation des vidéos...';

  @override
  String get loadingManyVideosHint =>
      'le téléchargement depuis le cloud ou la copie de gros fichiers peut prendre plus de temps';

  @override
  String get keepHdrHint =>
      'Les vidéos HDR utilisent HEVC pour conserver le HDR lorsque c’est possible. Sinon, elles sont converties en SDR.';

  @override
  String get hdrToSdrHint =>
      'la vidéo HDR sera convertie en SDR — les couleurs peuvent légèrement changer';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => 'choisissez un fichier vidéo';

  @override
  String get compressionComplete => 'compression terminée';

  @override
  String get compressionCompleted => 'compression terminée';

  @override
  String get compressionFailed => 'échec de la compression';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return 'espace insuffisant. environ $needed Mo requis, $available Mo disponibles.';
  }

  @override
  String get compressionUnsupported =>
      'format vidéo ou codec non pris en charge.';

  @override
  String get compressionUnreadable => 'impossible de lire la vidéo.';

  @override
  String get compressionFailedDescription =>
      'nous n\'avons pas pu compresser cette vidéo. réessayez ou choisissez-en une autre.';

  @override
  String get alreadyOptimized => 'déjà optimisée';

  @override
  String get alreadyOptimizedDescription =>
      'cette vidéo est déjà petite. essayez une qualité inférieure ou une autre vidéo.';

  @override
  String get tryAgain => 'réessayer';

  @override
  String youSavedSize(String size) {
    return 'vous avez économisé $size';
  }

  @override
  String get share => 'partager';

  @override
  String get shareOrSave => 'partager ou enregistrer dans…';

  @override
  String get compareVideos => 'comparer';

  @override
  String get originalVideo => 'avant';

  @override
  String get compressedVideo => 'après';

  @override
  String get hevcFallbackNotice =>
      'HEVC n\'était pas disponible, cette vidéo a donc été enregistrée en H.264';

  @override
  String get videoPreviewUnavailable => 'aperçu indisponible';

  @override
  String get save => 'enregistrer';

  @override
  String get saved => 'enregistré';

  @override
  String get holdToDeleteOriginals =>
      'maintenez le bouton pour supprimer les originaux';

  @override
  String get failedToShare => 'impossible de partager les vidéos. réessayez';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return '$saved vidéo(s) enregistrée(s) et $deleted original(aux) supprimé(s)';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'vidéos enregistrées, mais certains originaux n\'ont pas pu être supprimés : $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'vidéos enregistrées avec quelques problèmes : $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'certaines métadonnées de la galerie n\'ont pas pu être copiées';

  @override
  String get originalDeletionFailed =>
      'certains originaux n\'ont pas pu être supprimés';

  @override
  String get waiting => 'en attente';

  @override
  String get failed => 'échec';

  @override
  String videoProgress(int current, int total) {
    return 'vidéo $current sur $total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '$completed vidéos sur $total compressées';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'enregistrer $count vidéos',
      one: 'enregistrer 1 vidéo',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vidéos enregistrées dans la galerie',
      one: '1 vidéo enregistrée dans la galerie',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => 'impossible d\'enregistrer les vidéos. réessayez';

  @override
  String get photoAppPromptTitle => 'vous compressez aussi des photos ?';

  @override
  String get photoAppDescription =>
      'réduisez vos photos directement sur votre téléphone';
}
