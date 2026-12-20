// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class SRu extends S {
  SRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'by khlebobul';

  @override
  String get skip => 'пропустить';

  @override
  String get next => 'далее';

  @override
  String get getStarted => 'начать';

  @override
  String get onboardingPickTitle => 'выберите видео';

  @override
  String get onboardingPickDescription =>
      'выберите одно или несколько видео. minimo работает с локальными файлами и не трогает оригиналы';

  @override
  String get onboardingQualityTitle => 'выберите, что менять';

  @override
  String get onboardingQualityDescription =>
      'выберите готовый уровень качества или настройте разрешение и звук вручную';

  @override
  String get onboardingSaveTitle => 'приватно по умолчанию';

  @override
  String get onboardingSaveDescription =>
      'сжатие происходит на устройстве. видео никуда не загружаются; сохраните меньшую копию, когда результат устроит';

  @override
  String get todo => 'В разработке';

  @override
  String get about => 'о приложении';

  @override
  String get aboutStory =>
      'minimo (video) появился из простой проблемы.\n\nэтот проект даёт каждому удобную и бесплатную возможность сжимать видео прямо на мобильном устройстве, экономить память и сохранять важные моменты.';

  @override
  String get howCompressionWorksTitle => 'за счёт чего видео становится меньше';

  @override
  String get howCompressionWorksBody =>
      'minimo создаёт новую копию видео и сохраняет её компактнее. приложение может уменьшить битрейт, снизить размер картинки или убрать звук, если вы это выбрали.\n\nменьший битрейт значит, что в видео остаётся меньше мелких деталей, которые обычно сложно заметить. меньшее разрешение значит, что в каждом кадре меньше пикселей. так файл занимает меньше места.\n\nоригинал не меняется, а сжатие происходит на вашем устройстве.';

  @override
  String get openSourceNote =>
      'minimo (video) — проект с открытым исходным кодом. посмотрите код, следите за проектом или свяжитесь со мной';

  @override
  String get rateTheApp => 'оценить приложение';

  @override
  String get shareWithFriends => 'поделиться с друзьями';

  @override
  String get reportBug => 'сообщить об ошибке';

  @override
  String get bugReportBody => 'Опишите, что произошло и как повторить ошибку.';

  @override
  String shareAppText(String url) {
    return 'попробуй minimo (video) — простое приложение, чтобы сжимать видео прямо на телефоне: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'что нового в $version';
  }

  @override
  String get changelogSubtitle =>
      'изменения из обновлений, которые вы ещё не видели';

  @override
  String get changelogDone => 'понятно';

  @override
  String get projectWebsite => 'сайт проекта';

  @override
  String get githubRepository => 'репозиторий github';

  @override
  String get githubStarPrompt => 'Поддержите развитие minimo звездой на GitHub';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'мой сайт';

  @override
  String get myOtherApps => 'другие мои приложения';

  @override
  String get emailCopied => 'почта скопирована';

  @override
  String get settings => 'настройки';

  @override
  String get statistics => 'статистика';

  @override
  String get videosCompressedStat => 'видео сжато';

  @override
  String get spaceSavedStat => 'места сэкономлено';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'Мой результат с minimo (video) 🎬\nВидео сжато: $count\nОсвобождено места: $size\n\nПопробуй minimo и освободи место на телефоне: $url';
  }

  @override
  String get failedToShareStatistics =>
      'не удалось поделиться статистикой. попробуй ещё раз';

  @override
  String get statisticsSinceVersion =>
      'статистика может быть неполной: она хранится локально и собирается только с версии 1.0.8.';

  @override
  String addPrefix(String prefix) {
    return 'добавлять префикс \"$prefix\"';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'добавляет \"$prefix\" перед исходным именем файла. если выключить, имя останется исходным';
  }

  @override
  String get showOverheatWarning => 'показывать предупреждение о перегреве';

  @override
  String get showOverheatWarningDescription =>
      'показывает небольшой баннер во время сжатия, когда устройство может замедлиться';

  @override
  String get saveVideosToAlbum => 'сохранять видео в альбом';

  @override
  String saveVideosToAlbumDescription(String album) {
    return 'сохраняет сжатые видео в альбом $album вместо недавних сохранений';
  }

  @override
  String get saveOptionsTitle => 'как сохранить';

  @override
  String get saveAsNew => 'сохранить как новое';

  @override
  String get saveAsNewDescription =>
      'оставить оригинал и сохранить новое видео в галерею';

  @override
  String get saveBesideOriginal => 'сохранить рядом с оригиналом';

  @override
  String get saveBesideOriginalDescription =>
      'оставить оригинал и перенести его дату и метаданные';

  @override
  String get replaceOriginal => 'заменить оригинал';

  @override
  String get replaceOriginalDescription =>
      'сохраняет дату съёмки и доступные метаданные. «Фото» запросит подтверждение удаления оригинала';

  @override
  String get preventScreenSleep => 'не выключать экран';

  @override
  String get preventScreenSleepDescription =>
      'не даёт экрану уснуть, пока видео загружаются или сжимаются';

  @override
  String get clearCache => 'очистка кеша';

  @override
  String get clearCacheDescription =>
      'удаляет временные файлы приложения. видео в галерее останутся';

  @override
  String get holdToClearCache => 'удерживайте кнопку, чтобы очистить кеш';

  @override
  String get cacheCleared => 'кеш очищен';

  @override
  String get cacheClearFailed => 'не удалось очистить кеш';

  @override
  String get language => 'язык';

  @override
  String get languageDescription => 'выберите язык приложения';

  @override
  String get darkTheme => 'темная тема';

  @override
  String get darkThemeDescription => 'использовать темное оформление';

  @override
  String get system => 'система';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'сжатие может замедлиться, если устройство нагреется';

  @override
  String get iosBackgroundCompressionWarning =>
      'не сворачивайте minimo во время сжатия. иначе текущий ролик начнёт сжиматься заново после возвращения';

  @override
  String get targetSize => 'до размера';

  @override
  String get perVideo => 'лимит на каждое видео';

  @override
  String skipWithinLimit(int count, int total) {
    return 'уже в пределах лимита — $count из $total видео. сожмём только остальные.';
  }

  @override
  String get allWithinLimit =>
      'все видео уже укладываются в лимит. для сжатия уменьшите его.';

  @override
  String get smallerTarget => 'укажите размер меньше исходного';

  @override
  String get targetUnreachable =>
      'не удалось уложиться в лимит. укажите размер побольше.';

  @override
  String get positiveTarget => 'укажите размер больше нуля';

  @override
  String get quality => 'качество';

  @override
  String get resolution => 'разрешение';

  @override
  String get high => 'высокое';

  @override
  String get good => 'хорошее';

  @override
  String get medium => 'среднее';

  @override
  String get low => 'низкое';

  @override
  String get small => 'маленький';

  @override
  String get resolutionDescription =>
      'уменьшение разрешения сильнее всего сокращает размер';

  @override
  String get videoBitrate => 'битрейт видео';

  @override
  String get videoBitrateDescription =>
      'задайте целевой битрейт или доверьте выбор профилю качества';

  @override
  String get automatic => 'авто';

  @override
  String get frameRate => 'частота кадров';

  @override
  String get frameRateDescription =>
      'ограничивает число кадров в секунду; меньшая частота источника не повышается';

  @override
  String get codec => 'кодек';

  @override
  String get codecDescription =>
      'H.264 совместим везде; HEVC может быть компактнее, но иногда заменяется на H.264';

  @override
  String get audio => 'звук';

  @override
  String get audioDescription =>
      'сохраните исходный звук или удалите его для меньшего размера';

  @override
  String get stereo => 'стерео';

  @override
  String get noAudio => 'без звука';

  @override
  String get original => 'оригинал';

  @override
  String get compressed => 'сжатое';

  @override
  String get simpleOptions => 'простой';

  @override
  String get advancedOptions => 'расширенный';

  @override
  String get balanced => 'баланс';

  @override
  String get qualityPresetDescription => 'сохраняет больше деталей';

  @override
  String get balancedPresetDescription => 'баланс размера и качества';

  @override
  String get smallerPresetDescription => 'делает файл минимального размера';

  @override
  String get onDeviceOpenSource => 'на устройстве • открытый исходный код';

  @override
  String get keepsOriginalWhenSavingsLow =>
      'оригинал останется, если экономия меньше 10%';

  @override
  String get bitrateReducedDescription =>
      'битрейт будет уменьшен для экономии места';

  @override
  String get resolutionReducedHdDescription =>
      'разрешение будет уменьшено до hd';

  @override
  String get resolutionReducedSdDescription =>
      'разрешение будет уменьшено до sd';

  @override
  String get better => 'лучше';

  @override
  String get smaller => 'меньше';

  @override
  String get noSavingsHint =>
      'попробуйте другой режим — размер почти не изменится';

  @override
  String get compress => 'сжать';

  @override
  String get compressing => 'сжатие...';

  @override
  String get cancel => 'отмена';

  @override
  String get holdToCancelCompression =>
      'удерживайте кнопку, чтобы отменить сжатие';

  @override
  String get compressionCancelled => 'сжатие отменено';

  @override
  String get unsavedResultsTitle => 'видео не сохранены';

  @override
  String get unsavedResultsMessage => 'выйти без сохранения сжатых видео?';

  @override
  String get leaveWithoutSaving => 'выйти без сохранения';

  @override
  String get stay => 'остаться';

  @override
  String get loadingExitTitle => 'видео ещё загружаются';

  @override
  String get loadingExitMessage =>
      'выйти, пока выбранные видео ещё загружаются?';

  @override
  String get leave => 'выйти';

  @override
  String get estimatingTimeRemaining => 'оцениваем оставшееся время...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'осталось примерно $count секунды',
      many: 'осталось примерно $count секунд',
      few: 'осталось примерно $count секунды',
      one: 'осталась примерно $count секунда',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'осталось примерно $count минуты',
      many: 'осталось примерно $count минут',
      few: 'осталось примерно $count минуты',
      one: 'осталась примерно $count минута',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'из галереи';

  @override
  String get pickFromFiles => 'из файлов';

  @override
  String get loadingVideos => 'импорт видео...';

  @override
  String get loadingManyVideosHint =>
      'загрузка из облака или копирование больших файлов может занять больше времени';

  @override
  String get keepHdrHint =>
      'Чтобы сохранить HDR, видео сжимается в HEVC. Если это невозможно, оно преобразуется в SDR.';

  @override
  String get hdrToSdrHint =>
      'HDR-видео будет переведено в SDR — цвета могут немного измениться';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => 'выберите видеофайл';

  @override
  String get compressionComplete => 'сжатие завершено';

  @override
  String get compressionCompleted => 'сжатие завершено';

  @override
  String get compressionFailed => 'не удалось сжать видео';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return 'недостаточно места. нужно около $needed МБ, доступно $available МБ.';
  }

  @override
  String get compressionUnsupported =>
      'формат видео или кодек не поддерживается.';

  @override
  String get compressionUnreadable => 'не удалось прочитать видео.';

  @override
  String get compressionFailedDescription =>
      'попробуйте ещё раз или выберите другое видео.';

  @override
  String get alreadyOptimized => 'уже оптимизировано';

  @override
  String get alreadyOptimizedDescription =>
      'это видео уже маленькое. попробуйте снизить качество или выберите другое видео.';

  @override
  String get tryAgain => 'попробовать снова';

  @override
  String youSavedSize(String size) {
    return 'экономия $size';
  }

  @override
  String get share => 'поделиться';

  @override
  String get shareOrSave => 'поделиться или сохранить в…';

  @override
  String get compareVideos => 'сравнить';

  @override
  String get originalVideo => 'было';

  @override
  String get compressedVideo => 'стало';

  @override
  String get hevcFallbackNotice => 'HEVC недоступен — видео сохранено в H.264';

  @override
  String get videoPreviewUnavailable => 'предпросмотр недоступен';

  @override
  String get save => 'сохранить';

  @override
  String get saved => 'сохранено';

  @override
  String get holdToDeleteOriginals =>
      'удерживайте кнопку, чтобы удалить оригиналы';

  @override
  String get failedToShare => 'не удалось поделиться видео. попробуйте ещё раз';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return 'сохранено видео: $saved, удалено оригиналов: $deleted';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'видео сохранены, но некоторые оригиналы удалить не удалось: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'видео сохранены с замечаниями: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'некоторые метаданные галереи перенести не удалось';

  @override
  String get originalDeletionFailed => 'некоторые оригиналы удалить не удалось';

  @override
  String get waiting => 'ожидает';

  @override
  String get failed => 'ошибка';

  @override
  String videoProgress(int current, int total) {
    return 'видео $current из $total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return 'сжато видео: $completed из $total';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'сохранить $count видео',
      many: 'сохранить $count видео',
      few: 'сохранить $count видео',
      one: 'сохранить $count видео',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count видео сохранено в галерею',
      many: '$count видео сохранено в галерею',
      few: '$count видео сохранено в галерею',
      one: '$count видео сохранено в галерею',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => 'не удалось сохранить видео. попробуйте ещё раз';

  @override
  String get photoAppPromptTitle => 'сжимаете и фото?';

  @override
  String get photoAppDescription => 'сжимайте фото прямо на телефоне';
}
