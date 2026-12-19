// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class SIt extends S {
  SIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'di khlebobul';

  @override
  String get skip => 'salta';

  @override
  String get next => 'avanti';

  @override
  String get getStarted => 'inizia';

  @override
  String get onboardingPickTitle => 'scegli i video';

  @override
  String get onboardingPickDescription =>
      'scegli uno o più video. minimo usa file locali e lascia intatti gli originali';

  @override
  String get onboardingQualityTitle => 'scegli cosa modificare';

  @override
  String get onboardingQualityDescription =>
      'scegli un livello di qualità o regola manualmente risoluzione e audio';

  @override
  String get onboardingSaveTitle => 'privato per impostazione predefinita';

  @override
  String get onboardingSaveDescription =>
      'la compressione avviene sul dispositivo. i video non vengono caricati altrove; salva la copia più piccola quando il risultato ti soddisfa';

  @override
  String get todo => 'PROSSIMAMENTE';

  @override
  String get about => 'informazioni';

  @override
  String get aboutStory =>
      'minimo (video) nasce da una semplice frustrazione.\n\nquesto progetto offre a tutti un modo comodo e gratuito per comprimere video direttamente su un dispositivo mobile, risparmiare spazio e conservare i momenti importanti.';

  @override
  String get howCompressionWorksTitle => 'come si riduce un video';

  @override
  String get howCompressionWorksBody =>
      'minimo crea una nuova copia del video e la memorizza in modo più efficiente. può ridurre il bitrate, diminuire le dimensioni dell\'immagine o rimuovere l\'audio.\n\nun bitrate più basso conserva meno piccoli dettagli difficili da notare. una risoluzione più bassa significa meno pixel per fotogramma. entrambi riducono le dimensioni del file.\n\nil video originale resta intatto e la compressione avviene sul dispositivo.';

  @override
  String get openSourceNote =>
      'minimo (video) è open source. esplora il codice, segui il progetto o contattami';

  @override
  String get rateTheApp => 'valuta l\'app';

  @override
  String get shareWithFriends => 'condividi con gli amici';

  @override
  String get reportBug => 'segnala un problema';

  @override
  String get bugReportBody =>
      'Descrivi cosa è successo e come riprodurre il problema.';

  @override
  String shareAppText(String url) {
    return 'prova minimo (video), un\'app semplice per ridurre i video sul telefono: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'novità di $version';
  }

  @override
  String get changelogSubtitle =>
      'modifiche degli aggiornamenti che non hai ancora visto';

  @override
  String get changelogDone => 'capito';

  @override
  String get projectWebsite => 'sito del progetto';

  @override
  String get githubRepository => 'repository github';

  @override
  String get githubStarPrompt => 'Sostieni minimo con una stella su GitHub';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'il mio sito';

  @override
  String get myOtherApps => 'le mie altre app';

  @override
  String get emailCopied => 'e-mail copiata';

  @override
  String get settings => 'impostazioni';

  @override
  String get statistics => 'statistiche';

  @override
  String get videosCompressedStat => 'video compressi';

  @override
  String get spaceSavedStat => 'spazio risparmiato';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'I miei risultati con minimo (video) 🎬\nVideo compressi: $count\nSpazio risparmiato: $size\n\nProva minimo e libera spazio sul telefono: $url';
  }

  @override
  String get failedToShareStatistics =>
      'impossibile condividere le statistiche. riprova';

  @override
  String get statisticsSinceVersion =>
      'le statistiche potrebbero essere incomplete: vengono archiviate localmente e raccolte solo dalla versione 1.0.8.';

  @override
  String addPrefix(String prefix) {
    return 'aggiungi il prefisso \"$prefix\"';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'aggiunge \"$prefix\" prima del nome originale. disattivando l\'opzione, il nome originale viene mantenuto';
  }

  @override
  String get showOverheatWarning => 'mostra avviso di surriscaldamento';

  @override
  String get showOverheatWarningDescription =>
      'mostra un piccolo avviso durante la compressione quando il dispositivo potrebbe rallentare';

  @override
  String get saveVideosToAlbum => 'salva i video in un album';

  @override
  String saveVideosToAlbumDescription(String album) {
    return 'salva i video compressi nell\'album $album invece che tra gli elementi recenti';
  }

  @override
  String get saveOptionsTitle => 'come salvare';

  @override
  String get saveAsNew => 'salva come nuovo';

  @override
  String get saveAsNewDescription =>
      'mantieni l\'originale e salva un nuovo video nella galleria';

  @override
  String get saveBesideOriginal => 'salva accanto all\'originale';

  @override
  String get saveBesideOriginalDescription =>
      'mantieni l\'originale e copia data e metadati';

  @override
  String get replaceOriginal => 'sostituisci l\'originale';

  @override
  String get replaceOriginalDescription =>
      'il video compresso verrà salvato, poi Foto chiederà di confermare l\'eliminazione dell\'originale';

  @override
  String get preventScreenSleep => 'mantieni lo schermo acceso';

  @override
  String get preventScreenSleepDescription =>
      'impedisce allo schermo di spegnersi durante il caricamento o la compressione';

  @override
  String get clearCache => 'svuota cache';

  @override
  String get clearCacheDescription =>
      'rimuove i file temporanei dell\'app. i video salvati nella galleria restano intatti';

  @override
  String get holdToClearCache =>
      'tieni premuto il pulsante per svuotare la cache';

  @override
  String get cacheCleared => 'cache svuotata';

  @override
  String get cacheClearFailed => 'impossibile svuotare la cache';

  @override
  String get language => 'lingua';

  @override
  String get languageDescription => 'scegli la lingua dell\'app';

  @override
  String get darkTheme => 'tema scuro';

  @override
  String get darkThemeDescription => 'usa l\'aspetto scuro';

  @override
  String get system => 'sistema';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'la compressione può rallentare se il dispositivo si surriscalda';

  @override
  String get iosBackgroundCompressionWarning =>
      'mantieni minimo aperto durante la compressione. se esci, il video corrente ripartirà quando torni';

  @override
  String get targetSize => 'dimensione';

  @override
  String get perVideo => 'limite per video';

  @override
  String skipWithinLimit(int count, int total) {
    return 'salteremo $count video su $total perché rientrano già nel limite.';
  }

  @override
  String get allWithinLimit =>
      'tutti i video rientrano già nel limite. riducilo per comprimerli.';

  @override
  String get smallerTarget => 'scegli una dimensione inferiore';

  @override
  String get targetUnreachable =>
      'impossibile rispettare il limite. scegli una dimensione maggiore.';

  @override
  String get positiveTarget => 'inserisci un valore positivo';

  @override
  String get quality => 'qualità';

  @override
  String get resolution => 'risoluzione';

  @override
  String get high => 'alta';

  @override
  String get good => 'buona';

  @override
  String get medium => 'media';

  @override
  String get low => 'bassa';

  @override
  String get small => 'piccolo';

  @override
  String get resolutionDescription =>
      'riduci le dimensioni per risparmiare più spazio';

  @override
  String get videoBitrate => 'bitrate video';

  @override
  String get videoBitrateDescription =>
      'imposta un bitrate obiettivo o lascia che lo scelga il livello di qualità';

  @override
  String get automatic => 'auto';

  @override
  String get frameRate => 'frequenza fotogrammi';

  @override
  String get frameRateDescription =>
      'limita i fotogrammi al secondo in uscita; frequenze sorgente inferiori restano invariate';

  @override
  String get codec => 'codec';

  @override
  String get codecDescription =>
      'H.264 funziona ovunque; HEVC può essere più piccolo, ma può tornare a H.264';

  @override
  String get audio => 'audio';

  @override
  String get audioDescription =>
      'mantieni l\'audio originale o rimuovilo per risparmiare più spazio';

  @override
  String get stereo => 'stereo';

  @override
  String get noAudio => 'senza audio';

  @override
  String get original => 'originale';

  @override
  String get compressed => 'compresso';

  @override
  String get simpleOptions => 'semplice';

  @override
  String get advancedOptions => 'avanzato';

  @override
  String get balanced => 'bilanciato';

  @override
  String get qualityPresetDescription => 'mantiene più dettagli';

  @override
  String get balancedPresetDescription =>
      'file più piccolo con resa bilanciata';

  @override
  String get smallerPresetDescription => 'crea il file più piccolo';

  @override
  String get onDeviceOpenSource => 'sul dispositivo • open source';

  @override
  String get keepsOriginalWhenSavingsLow =>
      'mantiene l’originale se risparmia meno del 10%';

  @override
  String get bitrateReducedDescription =>
      'il bitrate verrà ridotto per risparmiare spazio';

  @override
  String get resolutionReducedHdDescription =>
      'la risoluzione verrà ridotta a hd';

  @override
  String get resolutionReducedSdDescription =>
      'la risoluzione verrà ridotta a sd';

  @override
  String get better => 'migliore';

  @override
  String get smaller => 'più piccolo';

  @override
  String get noSavingsHint =>
      'prova un\'altra modalità — questa non ridurrà le dimensioni';

  @override
  String get compress => 'comprimi';

  @override
  String get compressing => 'compressione...';

  @override
  String get cancel => 'annulla';

  @override
  String get holdToCancelCompression =>
      'tieni premuto il pulsante per annullare la compressione';

  @override
  String get compressionCancelled => 'compressione annullata';

  @override
  String get unsavedResultsTitle => 'video non salvati';

  @override
  String get unsavedResultsMessage => 'uscire senza salvare i video compressi?';

  @override
  String get leaveWithoutSaving => 'esci senza salvare';

  @override
  String get stay => 'rimani';

  @override
  String get loadingExitTitle => 'i video sono ancora in caricamento';

  @override
  String get loadingExitMessage =>
      'uscire mentre i video selezionati sono ancora in caricamento?';

  @override
  String get leave => 'esci';

  @override
  String get estimatingTimeRemaining => 'stima del tempo rimanente...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'circa $count secondi rimanenti',
      one: 'circa 1 secondo rimanente',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'circa $count minuti rimanenti',
      one: 'circa 1 minuto rimanente',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'dalla galleria';

  @override
  String get pickFromFiles => 'dai file';

  @override
  String get loadingVideos => 'importazione video...';

  @override
  String get loadingManyVideosHint =>
      'il download dal cloud o la copia di file grandi può richiedere più tempo';

  @override
  String get keepHdrHint =>
      'I video HDR usano HEVC per mantenere l’HDR quando possibile. Altrimenti vengono convertiti in SDR.';

  @override
  String get hdrToSdrHint =>
      'il video HDR verrà convertito in SDR — i colori potrebbero cambiare leggermente';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => 'scegli un file video';

  @override
  String get compressionComplete => 'compressione completata';

  @override
  String get compressionCompleted => 'compressione completata';

  @override
  String get compressionFailed => 'compressione non riuscita';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return 'spazio insufficiente. servono circa $needed MB, disponibili $available MB.';
  }

  @override
  String get compressionUnsupported => 'formato video o codec non supportato.';

  @override
  String get compressionUnreadable => 'impossibile leggere il video.';

  @override
  String get compressionFailedDescription =>
      'non è stato possibile comprimere questo video. riprova o scegline un altro.';

  @override
  String get alreadyOptimized => 'già ottimizzato';

  @override
  String get alreadyOptimizedDescription =>
      'questo video è già piccolo. prova una qualità inferiore o scegli un altro video.';

  @override
  String get tryAgain => 'riprova';

  @override
  String youSavedSize(String size) {
    return 'hai risparmiato $size';
  }

  @override
  String get share => 'condividi';

  @override
  String get shareOrSave => 'condividi o salva in…';

  @override
  String get compareVideos => 'confronta';

  @override
  String get originalVideo => 'prima';

  @override
  String get compressedVideo => 'dopo';

  @override
  String get hevcFallbackNotice =>
      'HEVC non era disponibile, quindi il video è stato salvato come H.264';

  @override
  String get videoPreviewUnavailable => 'anteprima non disponibile';

  @override
  String get save => 'salva';

  @override
  String get saved => 'salvato';

  @override
  String get holdToDeleteOriginals =>
      'tieni premuto il pulsante per eliminare gli originali';

  @override
  String get failedToShare => 'impossibile condividere i video. riprova';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return 'video salvati: $saved; originali eliminati: $deleted';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'video salvati, ma alcuni originali non sono stati eliminati: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'video salvati con alcuni problemi: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'alcuni metadati della galleria non sono stati copiati';

  @override
  String get originalDeletionFailed =>
      'alcuni originali non sono stati eliminati';

  @override
  String get waiting => 'in attesa';

  @override
  String get failed => 'non riuscito';

  @override
  String videoProgress(int current, int total) {
    return 'video $current di $total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '$completed video su $total compressi';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'salva $count video',
      one: 'salva 1 video',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count video salvati nella galleria',
      one: '1 video salvato nella galleria',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => 'impossibile salvare i video. riprova';

  @override
  String get photoAppPromptTitle => 'comprimere anche le foto?';

  @override
  String get photoAppDescription => 'riduci le foto direttamente sul telefono';
}
