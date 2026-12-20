// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class SNl extends S {
  SNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'door khlebobul';

  @override
  String get skip => 'overslaan';

  @override
  String get next => 'volgende';

  @override
  String get getStarted => 'aan de slag';

  @override
  String get onboardingPickTitle => 'kies video\'s';

  @override
  String get onboardingPickDescription =>
      'kies een of meer video\'s. minimo werkt met lokale bestanden en laat de originelen ongewijzigd';

  @override
  String get onboardingQualityTitle => 'kies wat er verandert';

  @override
  String get onboardingQualityDescription =>
      'kies een kwaliteitsinstelling of pas de resolutie en audio handmatig aan';

  @override
  String get onboardingSaveTitle => 'standaard privé';

  @override
  String get onboardingSaveDescription =>
      'compressie gebeurt op je apparaat. video\'s worden nergens geüpload; bewaar de kleinere kopie wanneer je tevreden bent met het resultaat';

  @override
  String get todo => 'BINNENKORT';

  @override
  String get about => 'over de app';

  @override
  String get aboutStory =>
      'minimo (video) ontstond uit een eenvoudige frustratie.\n\ndit project geeft iedereen een handige en gratis manier om video\'s rechtstreeks op een mobiel apparaat te comprimeren, opslagruimte te besparen en belangrijke momenten te bewaren.';

  @override
  String get howCompressionWorksTitle => 'hoe een video kleiner wordt';

  @override
  String get howCompressionWorksBody =>
      'minimo maakt een nieuwe kopie van je video en slaat die efficiënter op. het kan de bitrate verlagen, de beeldgrootte verkleinen of audio verwijderen als je daarvoor kiest.\n\neen lagere bitrate bewaart minder kleine details die moeilijk opvallen. een lagere resolutie betekent minder pixels per frame. beide verkleinen het bestand.\n\nje originele video blijft ongewijzigd en de compressie gebeurt op je apparaat.';

  @override
  String get openSourceNote =>
      'minimo (video) is open source. bekijk de code, volg het project of neem contact op';

  @override
  String get rateTheApp => 'beoordeel de app';

  @override
  String get shareWithFriends => 'delen met vrienden';

  @override
  String get reportBug => 'een fout melden';

  @override
  String get bugReportBody =>
      'Beschrijf wat er is gebeurd en hoe de fout kan worden gereproduceerd.';

  @override
  String shareAppText(String url) {
    return 'probeer minimo (video), een eenvoudige app om video\'s op je telefoon kleiner te maken: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'nieuw in $version';
  }

  @override
  String get changelogSubtitle =>
      'wijzigingen uit updates die je nog niet hebt gezien';

  @override
  String get changelogDone => 'begrepen';

  @override
  String get projectWebsite => 'projectwebsite';

  @override
  String get githubRepository => 'github-repository';

  @override
  String get githubStarPrompt => 'Steun minimo met een ster op GitHub';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'mijn website';

  @override
  String get myOtherApps => 'mijn andere apps';

  @override
  String get emailCopied => 'e-mailadres gekopieerd';

  @override
  String get settings => 'instellingen';

  @override
  String get statistics => 'statistieken';

  @override
  String get videosCompressedStat => 'video\'s gecomprimeerd';

  @override
  String get spaceSavedStat => 'ruimte bespaard';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'Mijn resultaten met minimo (video) 🎬\nGecomprimeerde video’s: $count\nBespaarde ruimte: $size\n\nProbeer minimo en maak ruimte vrij op je telefoon: $url';
  }

  @override
  String get failedToShareStatistics =>
      'statistieken delen is mislukt. probeer het opnieuw';

  @override
  String get statisticsSinceVersion =>
      'de statistieken kunnen onvolledig zijn: ze worden lokaal opgeslagen en pas sinds versie 1.0.8 verzameld.';

  @override
  String addPrefix(String prefix) {
    return 'voorvoegsel \"$prefix\" toevoegen';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'voegt \"$prefix\" toe voor de oorspronkelijke bestandsnaam. uitschakelen behoudt de oorspronkelijke naam';
  }

  @override
  String get showOverheatWarning => 'waarschuwing voor oververhitting tonen';

  @override
  String get showOverheatWarningDescription =>
      'toont tijdens compressie een kleine melding wanneer het apparaat mogelijk trager wordt';

  @override
  String get saveVideosToAlbum => 'video\'s opslaan in album';

  @override
  String saveVideosToAlbumDescription(String album) {
    return 'slaat gecomprimeerde video\'s op in het album $album in plaats van bij recent opgeslagen items';
  }

  @override
  String get saveOptionsTitle => 'manier van opslaan';

  @override
  String get saveAsNew => 'opslaan als nieuw';

  @override
  String get saveAsNewDescription =>
      'behoud het origineel en sla een nieuwe video op in de galerij';

  @override
  String get saveBesideOriginal => 'naast origineel opslaan';

  @override
  String get saveBesideOriginalDescription =>
      'behoud het origineel en kopieer de datum en metadata';

  @override
  String get replaceOriginal => 'origineel vervangen';

  @override
  String get replaceOriginalDescription =>
      'behoudt de opnamedatum en ondersteunde metadata. Foto’s vraagt om bevestiging voordat het origineel wordt verwijderd';

  @override
  String get preventScreenSleep => 'scherm ingeschakeld houden';

  @override
  String get preventScreenSleepDescription =>
      'voorkomt dat het scherm in slaapstand gaat terwijl video\'s worden geladen of gecomprimeerd';

  @override
  String get clearCache => 'cache wissen';

  @override
  String get clearCacheDescription =>
      'verwijdert tijdelijke appbestanden. video\'s in je galerij blijven ongewijzigd';

  @override
  String get holdToClearCache => 'houd de knop ingedrukt om de cache te wissen';

  @override
  String get cacheCleared => 'cache gewist';

  @override
  String get cacheClearFailed => 'cache kon niet worden gewist';

  @override
  String get language => 'taal';

  @override
  String get languageDescription => 'kies de taal van de app';

  @override
  String get darkTheme => 'donker thema';

  @override
  String get darkThemeDescription => 'gebruik de donkere weergave';

  @override
  String get system => 'systeem';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'compressie kan trager worden als je apparaat warm wordt';

  @override
  String get iosBackgroundCompressionWarning =>
      'houd minimo open tijdens de compressie. als je de app verlaat, start de huidige video opnieuw wanneer je terugkomt';

  @override
  String get targetSize => 'doelgrootte';

  @override
  String get perVideo => 'limiet per video';

  @override
  String skipWithinLimit(int count, int total) {
    return 'we slaan $count van de $total video’s over die al binnen de limiet vallen.';
  }

  @override
  String get allWithinLimit =>
      'alle video’s vallen al binnen de limiet. verlaag de limiet om ze te comprimeren.';

  @override
  String get smallerTarget => 'kies een kleiner formaat';

  @override
  String get targetUnreachable =>
      'de video past niet binnen de limiet. kies een groter formaat.';

  @override
  String get positiveTarget => 'voer een positieve waarde in';

  @override
  String get quality => 'kwaliteit';

  @override
  String get resolution => 'resolutie';

  @override
  String get high => 'hoog';

  @override
  String get good => 'goed';

  @override
  String get medium => 'gemiddeld';

  @override
  String get low => 'laag';

  @override
  String get small => 'klein';

  @override
  String get resolutionDescription =>
      'verlaag de afmetingen voor de grootste ruimtebesparing';

  @override
  String get videoBitrate => 'videobitrate';

  @override
  String get videoBitrateDescription =>
      'stel een doelbitrate in of laat de kwaliteitsinstelling deze kiezen';

  @override
  String get automatic => 'auto';

  @override
  String get frameRate => 'framesnelheid';

  @override
  String get frameRateDescription =>
      'beperkt het aantal uitvoerframes per seconde; lagere bronwaarden blijven ongewijzigd';

  @override
  String get codec => 'codec';

  @override
  String get codecDescription =>
      'H.264 werkt overal; HEVC kan kleiner zijn, maar kan terugvallen op H.264';

  @override
  String get audio => 'audio';

  @override
  String get audioDescription =>
      'behoud de oorspronkelijke audio of verwijder deze om meer ruimte te besparen';

  @override
  String get stereo => 'stereo';

  @override
  String get noAudio => 'geen audio';

  @override
  String get original => 'origineel';

  @override
  String get compressed => 'gecomprimeerd';

  @override
  String get simpleOptions => 'eenvoudig';

  @override
  String get advancedOptions => 'geavanceerd';

  @override
  String get balanced => 'gebalanceerd';

  @override
  String get qualityPresetDescription => 'behoudt de meeste details';

  @override
  String get balancedPresetDescription =>
      'kleiner bestand met gebalanceerd beeld';

  @override
  String get smallerPresetDescription => 'maakt het kleinste bestand';

  @override
  String get onDeviceOpenSource => 'op je apparaat • open source';

  @override
  String get keepsOriginalWhenSavingsLow =>
      'behoudt het origineel bij minder dan 10% besparing';

  @override
  String get bitrateReducedDescription =>
      'de bitrate wordt verlaagd om ruimte te besparen';

  @override
  String get resolutionReducedHdDescription =>
      'de resolutie wordt verlaagd naar hd';

  @override
  String get resolutionReducedSdDescription =>
      'de resolutie wordt verlaagd naar sd';

  @override
  String get better => 'beter';

  @override
  String get smaller => 'kleiner';

  @override
  String get noSavingsHint =>
      'probeer een andere modus — deze maakt het bestand niet kleiner';

  @override
  String get compress => 'comprimeren';

  @override
  String get compressing => 'comprimeren...';

  @override
  String get cancel => 'annuleren';

  @override
  String get holdToCancelCompression =>
      'houd de knop ingedrukt om de compressie te annuleren';

  @override
  String get compressionCancelled => 'compressie geannuleerd';

  @override
  String get unsavedResultsTitle => 'video\'s niet opgeslagen';

  @override
  String get unsavedResultsMessage =>
      'verlaten zonder de gecomprimeerde video\'s op te slaan?';

  @override
  String get leaveWithoutSaving => 'verlaten zonder op te slaan';

  @override
  String get stay => 'blijven';

  @override
  String get loadingExitTitle => 'video\'s worden nog geladen';

  @override
  String get loadingExitMessage =>
      'verlaten terwijl de geselecteerde video\'s nog worden geladen?';

  @override
  String get leave => 'verlaten';

  @override
  String get estimatingTimeRemaining => 'resterende tijd schatten...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog ongeveer $count seconden',
      one: 'nog ongeveer 1 seconde',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog ongeveer $count minuten',
      one: 'nog ongeveer 1 minuut',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'uit galerij';

  @override
  String get pickFromFiles => 'uit bestanden';

  @override
  String get loadingVideos => 'video\'s importeren...';

  @override
  String get loadingManyVideosHint =>
      'downloaden uit cloudopslag of kopiëren van grote bestanden kan langer duren';

  @override
  String get keepHdrHint =>
      'HDR-video’s gebruiken HEVC om HDR waar mogelijk te behouden. Anders worden ze omgezet naar SDR.';

  @override
  String get hdrToSdrHint =>
      'HDR-video wordt omgezet naar SDR — kleuren kunnen iets afwijken';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => 'kies een videobestand';

  @override
  String get compressionComplete => 'compressie voltooid';

  @override
  String get compressionCompleted => 'compressie voltooid';

  @override
  String get compressionFailed => 'compressie mislukt';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return 'onvoldoende ruimte. ongeveer $needed MB nodig, $available MB beschikbaar.';
  }

  @override
  String get compressionUnsupported =>
      'videoformaat of codec niet ondersteund.';

  @override
  String get compressionUnreadable => 'kan de video niet lezen.';

  @override
  String get compressionFailedDescription =>
      'we konden deze video niet comprimeren. probeer het opnieuw of kies een andere video.';

  @override
  String get alreadyOptimized => 'al geoptimaliseerd';

  @override
  String get alreadyOptimizedDescription =>
      'deze video is al klein. probeer een lagere kwaliteit of kies een andere video.';

  @override
  String get tryAgain => 'opnieuw proberen';

  @override
  String youSavedSize(String size) {
    return 'je hebt $size bespaard';
  }

  @override
  String get share => 'delen';

  @override
  String get shareOrSave => 'delen of opslaan in…';

  @override
  String get compareVideos => 'vergelijken';

  @override
  String get originalVideo => 'voor';

  @override
  String get compressedVideo => 'na';

  @override
  String get hevcFallbackNotice =>
      'HEVC was niet beschikbaar, dus deze video is opgeslagen als H.264';

  @override
  String get videoPreviewUnavailable => 'voorbeeld niet beschikbaar';

  @override
  String get save => 'opslaan';

  @override
  String get saved => 'opgeslagen';

  @override
  String get holdToDeleteOriginals =>
      'houd de knop ingedrukt om originelen te verwijderen';

  @override
  String get failedToShare =>
      'de video\'s konden niet worden gedeeld. probeer het opnieuw';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return '$saved video(\'s) opgeslagen en $deleted origineel/originelen verwijderd';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'video\'s opgeslagen, maar sommige originelen konden niet worden verwijderd: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'video\'s opgeslagen met enkele problemen: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'sommige galerijmetadata kon niet worden gekopieerd';

  @override
  String get originalDeletionFailed =>
      'sommige originelen konden niet worden verwijderd';

  @override
  String get waiting => 'wachten';

  @override
  String get failed => 'mislukt';

  @override
  String videoProgress(int current, int total) {
    return 'video $current van $total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '$completed van $total video\'s gecomprimeerd';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count video\'s opslaan',
      one: '1 video opslaan',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count video\'s opgeslagen in galerij',
      one: '1 video opgeslagen in galerij',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave =>
      'de video\'s konden niet worden opgeslagen. probeer het opnieuw';

  @override
  String get photoAppPromptTitle => 'ook foto\'s comprimeren?';

  @override
  String get photoAppDescription =>
      'maak foto\'s kleiner, rechtstreeks op je telefoon';
}
