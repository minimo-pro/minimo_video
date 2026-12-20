// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class SEs extends S {
  SEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'por khlebobul';

  @override
  String get skip => 'omitir';

  @override
  String get next => 'siguiente';

  @override
  String get getStarted => 'empezar';

  @override
  String get onboardingPickTitle => 'elige videos';

  @override
  String get onboardingPickDescription =>
      'elige uno o varios videos. minimo trabaja con archivos locales y no modifica los originales';

  @override
  String get onboardingQualityTitle => 'elige qué cambiar';

  @override
  String get onboardingQualityDescription =>
      'elige un ajuste de calidad o configura manualmente la resolución y el audio';

  @override
  String get onboardingSaveTitle => 'privado por defecto';

  @override
  String get onboardingSaveDescription =>
      'la compresión ocurre en tu dispositivo. los videos no se suben a ningún sitio; guarda la copia más pequeña cuando te guste el resultado';

  @override
  String get todo => 'PRÓXIMAMENTE';

  @override
  String get about => 'acerca de';

  @override
  String get aboutStory =>
      'minimo (video) nació de una simple frustración.\n\neste proyecto ofrece a todos una forma cómoda y gratuita de comprimir videos directamente en un dispositivo móvil, ahorrar espacio y conservar los momentos importantes.';

  @override
  String get howCompressionWorksTitle => 'cómo se reduce el video';

  @override
  String get howCompressionWorksBody =>
      'minimo crea una copia nueva de tu video y la almacena de forma más eficiente. puede reducir la tasa de bits, la resolución o eliminar el audio si así lo eliges.\n\nuna tasa de bits menor conserva menos detalles pequeños difíciles de notar. una resolución menor implica menos píxeles por fotograma. ambas reducen el tamaño del archivo.\n\nel video original no se modifica y la compresión ocurre en tu dispositivo.';

  @override
  String get openSourceNote =>
      'minimo (video) es de código abierto. explora el código, sigue el proyecto o ponte en contacto';

  @override
  String get rateTheApp => 'valorar la app';

  @override
  String get shareWithFriends => 'compartir con amigos';

  @override
  String get reportBug => 'informar de un error';

  @override
  String get bugReportBody =>
      'Describe qué ocurrió y cómo reproducir el error.';

  @override
  String shareAppText(String url) {
    return 'prueba minimo (video), una app sencilla para reducir videos en tu teléfono: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'novedades de $version';
  }

  @override
  String get changelogSubtitle =>
      'cambios de actualizaciones que aún no has visto';

  @override
  String get changelogDone => 'entendido';

  @override
  String get projectWebsite => 'sitio web del proyecto';

  @override
  String get githubRepository => 'repositorio de github';

  @override
  String get githubStarPrompt => 'Apoya a minimo con una estrella en GitHub';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'mi sitio web';

  @override
  String get myOtherApps => 'mis otras apps';

  @override
  String get emailCopied => 'correo copiado';

  @override
  String get settings => 'ajustes';

  @override
  String get statistics => 'estadísticas';

  @override
  String get videosCompressedStat => 'vídeos comprimidos';

  @override
  String get spaceSavedStat => 'espacio ahorrado';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'Mis resultados con minimo (video) 🎬\nVídeos comprimidos: $count\nEspacio ahorrado: $size\n\nPrueba minimo y libera espacio en tu teléfono: $url';
  }

  @override
  String get failedToShareStatistics =>
      'no se pudieron compartir las estadísticas. inténtalo de nuevo';

  @override
  String get statisticsSinceVersion =>
      'las estadísticas pueden estar incompletas: se guardan localmente y solo se recopilan desde la versión 1.0.8.';

  @override
  String addPrefix(String prefix) {
    return 'añadir el prefijo \"$prefix\"';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'añade \"$prefix\" antes del nombre original. al desactivarlo se conserva el nombre original';
  }

  @override
  String get showOverheatWarning => 'mostrar aviso de sobrecalentamiento';

  @override
  String get showOverheatWarningDescription =>
      'muestra un pequeño aviso durante la compresión si el dispositivo puede ralentizarse';

  @override
  String get saveVideosToAlbum => 'guardar videos en un álbum';

  @override
  String saveVideosToAlbumDescription(String album) {
    return 'guarda los videos comprimidos en el álbum $album en vez de elementos recientes';
  }

  @override
  String get saveOptionsTitle => 'cómo guardar';

  @override
  String get saveAsNew => 'guardar como nuevo';

  @override
  String get saveAsNewDescription =>
      'conservar el original y guardar un video nuevo en la galería';

  @override
  String get saveBesideOriginal => 'guardar junto al original';

  @override
  String get saveBesideOriginalDescription =>
      'conservar el original y copiar su fecha y metadatos';

  @override
  String get replaceOriginal => 'reemplazar el original';

  @override
  String get replaceOriginalDescription =>
      'conserva la fecha y los metadatos compatibles del original. Fotos pedirá confirmación antes de eliminarlo';

  @override
  String get preventScreenSleep => 'mantener la pantalla encendida';

  @override
  String get preventScreenSleepDescription =>
      'evita que la pantalla se apague mientras se cargan o comprimen videos';

  @override
  String get clearCache => 'borrar caché';

  @override
  String get clearCacheDescription =>
      'elimina archivos temporales de la app. los videos guardados en la galería no se modifican';

  @override
  String get holdToClearCache => 'mantén pulsado el botón para borrar la caché';

  @override
  String get cacheCleared => 'caché borrada';

  @override
  String get cacheClearFailed => 'no se pudo borrar la caché';

  @override
  String get language => 'idioma';

  @override
  String get languageDescription => 'elige el idioma de la app';

  @override
  String get darkTheme => 'tema oscuro';

  @override
  String get darkThemeDescription => 'usar apariencia oscura';

  @override
  String get system => 'sistema';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'la compresión puede ralentizarse si el dispositivo se calienta';

  @override
  String get iosBackgroundCompressionWarning =>
      'mantén minimo abierto durante la compresión. si sales, el video actual se reiniciará al volver';

  @override
  String get targetSize => 'tamaño final';

  @override
  String get perVideo => 'límite por vídeo';

  @override
  String skipWithinLimit(int count, int total) {
    return 'omitiremos $count de $total vídeos que ya cumplen el límite.';
  }

  @override
  String get allWithinLimit =>
      'todos los vídeos cumplen el límite. redúcelo para comprimirlos.';

  @override
  String get smallerTarget => 'elige un tamaño menor';

  @override
  String get targetUnreachable =>
      'no se pudo alcanzar el límite. elige un tamaño mayor.';

  @override
  String get positiveTarget => 'introduce un tamaño positivo';

  @override
  String get quality => 'calidad';

  @override
  String get resolution => 'resolución';

  @override
  String get high => 'alta';

  @override
  String get good => 'buena';

  @override
  String get medium => 'media';

  @override
  String get low => 'baja';

  @override
  String get small => 'pequeño';

  @override
  String get resolutionDescription =>
      'reduce las dimensiones para ahorrar el máximo espacio';

  @override
  String get videoBitrate => 'tasa de bits del video';

  @override
  String get videoBitrateDescription =>
      'define una tasa de bits objetivo o deja que el ajuste de calidad la elija';

  @override
  String get automatic => 'auto';

  @override
  String get frameRate => 'fotogramas por segundo';

  @override
  String get frameRateDescription =>
      'limita los fotogramas de salida por segundo; no aumenta frecuencias de origen menores';

  @override
  String get codec => 'códec';

  @override
  String get codecDescription =>
      'H.264 funciona en todas partes; HEVC puede ocupar menos, pero puede cambiar a H.264';

  @override
  String get audio => 'audio';

  @override
  String get audioDescription =>
      'conserva el audio original o elimínalo para ahorrar más espacio';

  @override
  String get stereo => 'estéreo';

  @override
  String get noAudio => 'sin audio';

  @override
  String get original => 'original';

  @override
  String get compressed => 'comprimido';

  @override
  String get simpleOptions => 'simple';

  @override
  String get advancedOptions => 'avanzado';

  @override
  String get balanced => 'equilibrado';

  @override
  String get qualityPresetDescription => 'conserva más detalles';

  @override
  String get balancedPresetDescription =>
      'archivo más pequeño con aspecto equilibrado';

  @override
  String get smallerPresetDescription => 'crea el archivo más pequeño';

  @override
  String get onDeviceOpenSource => 'en el dispositivo • código abierto';

  @override
  String get keepsOriginalWhenSavingsLow =>
      'conserva el original si ahorra menos del 10%';

  @override
  String get bitrateReducedDescription =>
      'la tasa de bits se reducirá para ahorrar espacio';

  @override
  String get resolutionReducedHdDescription => 'la resolución se reducirá a hd';

  @override
  String get resolutionReducedSdDescription => 'la resolución se reducirá a sd';

  @override
  String get better => 'mejor';

  @override
  String get smaller => 'menor';

  @override
  String get noSavingsHint => 'prueba otro modo: este no reducirá el tamaño';

  @override
  String get compress => 'comprimir';

  @override
  String get compressing => 'comprimiendo...';

  @override
  String get cancel => 'cancelar';

  @override
  String get holdToCancelCompression =>
      'mantén pulsado el botón para cancelar la compresión';

  @override
  String get compressionCancelled => 'compresión cancelada';

  @override
  String get unsavedResultsTitle => 'videos sin guardar';

  @override
  String get unsavedResultsMessage =>
      '¿salir sin guardar los videos comprimidos?';

  @override
  String get leaveWithoutSaving => 'salir sin guardar';

  @override
  String get stay => 'quedarse';

  @override
  String get loadingExitTitle => 'los videos aún se están cargando';

  @override
  String get loadingExitMessage =>
      '¿salir mientras los videos seleccionados aún se están cargando?';

  @override
  String get leave => 'salir';

  @override
  String get estimatingTimeRemaining => 'calculando el tiempo restante...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'quedan cerca de $count segundos',
      one: 'queda cerca de 1 segundo',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'quedan cerca de $count minutos',
      one: 'queda cerca de 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'desde la galería';

  @override
  String get pickFromFiles => 'desde archivos';

  @override
  String get loadingVideos => 'importando videos...';

  @override
  String get loadingManyVideosHint =>
      'descargar desde la nube o copiar archivos grandes puede tardar más';

  @override
  String get keepHdrHint =>
      'Los videos HDR se comprimen en HEVC para conservar el HDR cuando es posible. De lo contrario, se convierten a SDR.';

  @override
  String get hdrToSdrHint =>
      'el video HDR se convertirá a SDR — los colores pueden cambiar un poco';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => 'elige un archivo de video';

  @override
  String get compressionComplete => 'compresión completa';

  @override
  String get compressionCompleted => 'compresión completada';

  @override
  String get compressionFailed => 'falló la compresión';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return 'espacio insuficiente. se necesitan unos $needed MB y hay $available MB disponibles.';
  }

  @override
  String get compressionUnsupported =>
      'formato de vídeo o códec no compatible.';

  @override
  String get compressionUnreadable => 'no se pudo leer el vídeo.';

  @override
  String get compressionFailedDescription =>
      'no pudimos comprimir este video. inténtalo de nuevo o elige otro.';

  @override
  String get alreadyOptimized => 'ya está optimizado';

  @override
  String get alreadyOptimizedDescription =>
      'este video ya es pequeño. prueba con menor calidad o elige otro.';

  @override
  String get tryAgain => 'intentar de nuevo';

  @override
  String youSavedSize(String size) {
    return 'ahorraste $size';
  }

  @override
  String get share => 'compartir';

  @override
  String get shareOrSave => 'compartir o guardar en…';

  @override
  String get compareVideos => 'comparar';

  @override
  String get originalVideo => 'antes';

  @override
  String get compressedVideo => 'después';

  @override
  String get hevcFallbackNotice =>
      'HEVC no estaba disponible, así que el video se guardó como H.264';

  @override
  String get videoPreviewUnavailable => 'vista previa no disponible';

  @override
  String get save => 'guardar';

  @override
  String get saved => 'guardado';

  @override
  String get holdToDeleteOriginals =>
      'mantén pulsado el botón para eliminar los originales';

  @override
  String get failedToShare =>
      'no se pudieron compartir los videos. inténtalo de nuevo';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return 'videos guardados: $saved; originales eliminados: $deleted';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'los videos se guardaron, pero no se pudieron eliminar algunos originales: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'los videos se guardaron con algunos problemas: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'no se pudieron copiar algunos metadatos de la galería';

  @override
  String get originalDeletionFailed =>
      'no se pudieron eliminar algunos originales';

  @override
  String get waiting => 'esperando';

  @override
  String get failed => 'fallido';

  @override
  String videoProgress(int current, int total) {
    return 'video $current de $total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '$completed de $total videos comprimidos';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'guardar $count videos',
      one: 'guardar 1 video',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos guardados en la galería',
      one: '1 video guardado en la galería',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave =>
      'no se pudieron guardar los videos. inténtalo de nuevo';

  @override
  String get photoAppPromptTitle => '¿también comprimes fotos?';

  @override
  String get photoAppDescription =>
      'reduce el tamaño de tus fotos desde el móvil';
}
