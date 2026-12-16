// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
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
  String get localeName => 'ru';

  static String m0(prefix) => "добавлять префикс \"${prefix}\"";

  static String m1(prefix) =>
      "добавляет \"${prefix}\" перед исходным именем файла. если выключить, имя останется исходным";

  static String m2(version) => "что нового в ${version}";

  static String m3(needed, available) =>
      "недостаточно места. нужно около ${needed} МБ, доступно ${available} МБ.";

  static String m4(count) =>
      "${Intl.plural(count, one: 'осталась примерно 1 минута', few: 'осталось примерно ${count} минуты', many: 'осталось примерно ${count} минут', other: 'осталось примерно ${count} минуты')}";

  static String m5(count) =>
      "${Intl.plural(count, one: 'сохранить 1 видео', few: 'сохранить ${count} видео', many: 'сохранить ${count} видео', other: 'сохранить ${count} видео')}";

  static String m6(album) =>
      "сохраняет сжатые видео в альбом ${album} вместо недавних сохранений";

  static String m7(error) =>
      "видео сохранены, но некоторые оригиналы удалить не удалось: ${error}";

  static String m8(saved, deleted) =>
      "сохранено видео: ${saved}, удалено оригиналов: ${deleted}";

  static String m9(count) =>
      "${Intl.plural(count, one: '1 видео сохранено в галерею', few: '${count} видео сохранено в галерею', many: '${count} видео сохранено в галерею', other: '${count} видео сохранено в галерею')}";

  static String m10(error) => "видео сохранены с замечаниями: ${error}";

  static String m11(count) =>
      "${Intl.plural(count, one: 'осталась примерно 1 секунда', few: 'осталось примерно ${count} секунды', many: 'осталось примерно ${count} секунд', other: 'осталось примерно ${count} секунды')}";

  static String m12(url) =>
      "попробуй minimo (video) — простое приложение, чтобы сжимать видео прямо на телефоне: ${url}";

  static String m13(count, size, url) =>
      "Мой результат с minimo (video) 🎬\nВидео сжато: ${count}\nОсвобождено места: ${size}\n\nПопробуй minimo и освободи место на телефоне: ${url}";

  static String m14(current, total) => "видео ${current} из ${total}";

  static String m15(completed, total) =>
      "сжато видео: ${completed} из ${total}";

  static String m16(size) => "экономия ${size}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("о приложении"),
    "aboutStory": MessageLookupByLibrary.simpleMessage(
      "minimo (video) появился из простой проблемы.\n\nэтот проект даёт каждому удобную и бесплатную возможность сжимать видео прямо на мобильном устройстве, экономить память и сохранять важные моменты.",
    ),
    "addPrefix": m0,
    "addPrefixDescription": m1,
    "advancedOptions": MessageLookupByLibrary.simpleMessage("расширенный"),
    "alreadyOptimized": MessageLookupByLibrary.simpleMessage(
      "уже оптимизировано",
    ),
    "alreadyOptimizedDescription": MessageLookupByLibrary.simpleMessage(
      "это видео уже маленькое. попробуйте снизить качество или выберите другое видео.",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("minimo (video)"),
    "audio": MessageLookupByLibrary.simpleMessage("звук"),
    "audioDescription": MessageLookupByLibrary.simpleMessage(
      "сохраните исходный звук или удалите его для меньшего размера",
    ),
    "automatic": MessageLookupByLibrary.simpleMessage("авто"),
    "balanced": MessageLookupByLibrary.simpleMessage("баланс"),
    "balancedPresetDescription": MessageLookupByLibrary.simpleMessage(
      "меньше размер без сильной потери качества",
    ),
    "better": MessageLookupByLibrary.simpleMessage("лучше"),
    "bitrateReducedDescription": MessageLookupByLibrary.simpleMessage(
      "битрейт будет уменьшен для экономии места",
    ),
    "bugReportBody": MessageLookupByLibrary.simpleMessage(
      "Опишите, что произошло и как повторить ошибку.",
    ),
    "cacheClearFailed": MessageLookupByLibrary.simpleMessage(
      "не удалось очистить кеш",
    ),
    "cacheCleared": MessageLookupByLibrary.simpleMessage("кеш очищен"),
    "cancel": MessageLookupByLibrary.simpleMessage("отмена"),
    "changelogDone": MessageLookupByLibrary.simpleMessage("понятно"),
    "changelogSubtitle": MessageLookupByLibrary.simpleMessage(
      "изменения из обновлений, которые вы ещё не видели",
    ),
    "changelogTitle": m2,
    "clearCache": MessageLookupByLibrary.simpleMessage("очистка кеша"),
    "clearCacheDescription": MessageLookupByLibrary.simpleMessage(
      "удаляет временные файлы приложения. видео в галерее останутся",
    ),
    "codec": MessageLookupByLibrary.simpleMessage("кодек"),
    "codecDescription": MessageLookupByLibrary.simpleMessage(
      "H.264 совместим везде; HEVC может быть компактнее, но иногда заменяется на H.264",
    ),
    "compareVideos": MessageLookupByLibrary.simpleMessage("сравнить"),
    "compress": MessageLookupByLibrary.simpleMessage("сжать"),
    "compressed": MessageLookupByLibrary.simpleMessage("сжатое"),
    "compressedVideo": MessageLookupByLibrary.simpleMessage("стало"),
    "compressing": MessageLookupByLibrary.simpleMessage("сжатие..."),
    "compressionCancelled": MessageLookupByLibrary.simpleMessage(
      "сжатие отменено",
    ),
    "compressionComplete": MessageLookupByLibrary.simpleMessage(
      "сжатие завершено",
    ),
    "compressionCompleted": MessageLookupByLibrary.simpleMessage(
      "сжатие завершено",
    ),
    "compressionFailed": MessageLookupByLibrary.simpleMessage(
      "не удалось сжать видео",
    ),
    "compressionFailedDescription": MessageLookupByLibrary.simpleMessage(
      "попробуйте ещё раз или выберите другое видео.",
    ),
    "compressionSpaceRequired": m3,
    "compressionUnreadable": MessageLookupByLibrary.simpleMessage(
      "не удалось прочитать видео.",
    ),
    "compressionUnsupported": MessageLookupByLibrary.simpleMessage(
      "формат видео или кодек не поддерживается.",
    ),
    "darkTheme": MessageLookupByLibrary.simpleMessage("темная тема"),
    "darkThemeDescription": MessageLookupByLibrary.simpleMessage(
      "использовать темное оформление",
    ),
    "emailCopied": MessageLookupByLibrary.simpleMessage("почта скопирована"),
    "english": MessageLookupByLibrary.simpleMessage("english"),
    "estimatingTimeRemaining": MessageLookupByLibrary.simpleMessage(
      "оцениваем оставшееся время...",
    ),
    "failed": MessageLookupByLibrary.simpleMessage("ошибка"),
    "failedToPickVideos": MessageLookupByLibrary.simpleMessage(
      "выберите видеофайл",
    ),
    "failedToSave": MessageLookupByLibrary.simpleMessage(
      "не удалось сохранить видео. попробуйте ещё раз",
    ),
    "failedToShare": MessageLookupByLibrary.simpleMessage(
      "не удалось поделиться видео. попробуйте ещё раз",
    ),
    "failedToShareStatistics": MessageLookupByLibrary.simpleMessage(
      "не удалось поделиться статистикой. попробуй ещё раз",
    ),
    "frameRate": MessageLookupByLibrary.simpleMessage("частота кадров"),
    "frameRateDescription": MessageLookupByLibrary.simpleMessage(
      "ограничивает число кадров в секунду; меньшая частота источника не повышается",
    ),
    "getStarted": MessageLookupByLibrary.simpleMessage("начать"),
    "githubRepository": MessageLookupByLibrary.simpleMessage(
      "репозиторий github",
    ),
    "githubStarPrompt": MessageLookupByLibrary.simpleMessage(
      "Поддержите развитие minimo звездой на GitHub",
    ),
    "good": MessageLookupByLibrary.simpleMessage("хорошее"),
    "hdrToSdrHint": MessageLookupByLibrary.simpleMessage(
      "HDR-видео будет переведено в SDR — цвета могут немного измениться",
    ),
    "hdrToSdrLabel": MessageLookupByLibrary.simpleMessage("HDR → SDR"),
    "hevcFallbackNotice": MessageLookupByLibrary.simpleMessage(
      "HEVC недоступен — видео сохранено в H.264",
    ),
    "high": MessageLookupByLibrary.simpleMessage("высокое"),
    "holdToCancelCompression": MessageLookupByLibrary.simpleMessage(
      "удерживайте кнопку, чтобы отменить сжатие",
    ),
    "holdToClearCache": MessageLookupByLibrary.simpleMessage(
      "удерживайте кнопку, чтобы очистить кеш",
    ),
    "holdToDeleteOriginals": MessageLookupByLibrary.simpleMessage(
      "удерживайте кнопку, чтобы удалить оригиналы",
    ),
    "howCompressionWorksBody": MessageLookupByLibrary.simpleMessage(
      "minimo создаёт новую копию видео и сохраняет её компактнее. приложение может уменьшить битрейт, снизить размер картинки или убрать звук, если вы это выбрали.\n\nменьший битрейт значит, что в видео остаётся меньше мелких деталей, которые обычно сложно заметить. меньшее разрешение значит, что в каждом кадре меньше пикселей. так файл занимает меньше места.\n\nоригинал не меняется, а сжатие происходит на вашем устройстве.",
    ),
    "howCompressionWorksTitle": MessageLookupByLibrary.simpleMessage(
      "за счёт чего видео становится меньше",
    ),
    "iosBackgroundCompressionWarning": MessageLookupByLibrary.simpleMessage(
      "не сворачивайте minimo во время сжатия. иначе текущий ролик начнёт сжиматься заново после возвращения",
    ),
    "keepHdrHint": MessageLookupByLibrary.simpleMessage(
      "Чтобы сохранить HDR, видео сжимается в HEVC. Если это невозможно, оно преобразуется в SDR.",
    ),
    "keepsOriginalWhenSavingsLow": MessageLookupByLibrary.simpleMessage(
      "оригинал останется, если экономия меньше 10%",
    ),
    "language": MessageLookupByLibrary.simpleMessage("язык"),
    "languageDescription": MessageLookupByLibrary.simpleMessage(
      "выберите язык приложения",
    ),
    "leave": MessageLookupByLibrary.simpleMessage("выйти"),
    "leaveWithoutSaving": MessageLookupByLibrary.simpleMessage(
      "выйти без сохранения",
    ),
    "loadingExitMessage": MessageLookupByLibrary.simpleMessage(
      "выйти, пока выбранные видео ещё загружаются?",
    ),
    "loadingExitTitle": MessageLookupByLibrary.simpleMessage(
      "видео ещё загружаются",
    ),
    "loadingManyVideosHint": MessageLookupByLibrary.simpleMessage(
      "загрузка из облака или копирование больших файлов может занять больше времени",
    ),
    "loadingVideos": MessageLookupByLibrary.simpleMessage("импорт видео..."),
    "low": MessageLookupByLibrary.simpleMessage("низкое"),
    "madeByKhlebobul": MessageLookupByLibrary.simpleMessage("by khlebobul"),
    "medium": MessageLookupByLibrary.simpleMessage("среднее"),
    "metadataPreservationIncomplete": MessageLookupByLibrary.simpleMessage(
      "некоторые метаданные галереи перенести не удалось",
    ),
    "minutesRemaining": m4,
    "myOtherApps": MessageLookupByLibrary.simpleMessage(
      "другие мои приложения",
    ),
    "myWebsite": MessageLookupByLibrary.simpleMessage("мой сайт"),
    "next": MessageLookupByLibrary.simpleMessage("далее"),
    "noAudio": MessageLookupByLibrary.simpleMessage("без звука"),
    "noSavingsHint": MessageLookupByLibrary.simpleMessage(
      "попробуйте другой режим — размер почти не изменится",
    ),
    "onDeviceOpenSource": MessageLookupByLibrary.simpleMessage(
      "на устройстве • открытый исходный код",
    ),
    "onboardingPickDescription": MessageLookupByLibrary.simpleMessage(
      "выберите одно или несколько видео. minimo работает с локальными файлами и не трогает оригиналы",
    ),
    "onboardingPickTitle": MessageLookupByLibrary.simpleMessage(
      "выберите видео",
    ),
    "onboardingQualityDescription": MessageLookupByLibrary.simpleMessage(
      "выберите готовый уровень качества или настройте разрешение и звук вручную",
    ),
    "onboardingQualityTitle": MessageLookupByLibrary.simpleMessage(
      "выберите, что менять",
    ),
    "onboardingSaveDescription": MessageLookupByLibrary.simpleMessage(
      "сжатие происходит на устройстве. видео никуда не загружаются; сохраните меньшую копию, когда результат устроит",
    ),
    "onboardingSaveTitle": MessageLookupByLibrary.simpleMessage(
      "приватно по умолчанию",
    ),
    "openSourceNote": MessageLookupByLibrary.simpleMessage(
      "minimo (video) — проект с открытым исходным кодом. посмотрите код, следите за проектом или свяжитесь со мной",
    ),
    "original": MessageLookupByLibrary.simpleMessage("оригинал"),
    "originalDeletionFailed": MessageLookupByLibrary.simpleMessage(
      "некоторые оригиналы удалить не удалось",
    ),
    "originalVideo": MessageLookupByLibrary.simpleMessage("было"),
    "overheatWarning": MessageLookupByLibrary.simpleMessage(
      "сжатие может замедлиться, если устройство нагреется",
    ),
    "photoAppDescription": MessageLookupByLibrary.simpleMessage(
      "сжимайте фото прямо на телефоне",
    ),
    "photoAppPromptTitle": MessageLookupByLibrary.simpleMessage(
      "сжимаете и фото?",
    ),
    "pickFromFiles": MessageLookupByLibrary.simpleMessage("из файлов"),
    "pickFromGallery": MessageLookupByLibrary.simpleMessage("из галереи"),
    "preventScreenSleep": MessageLookupByLibrary.simpleMessage(
      "не выключать экран",
    ),
    "preventScreenSleepDescription": MessageLookupByLibrary.simpleMessage(
      "не даёт экрану уснуть, пока видео загружаются или сжимаются",
    ),
    "projectWebsite": MessageLookupByLibrary.simpleMessage("сайт проекта"),
    "quality": MessageLookupByLibrary.simpleMessage("качество"),
    "qualityPresetDescription": MessageLookupByLibrary.simpleMessage(
      "сохраняет больше деталей",
    ),
    "rateTheApp": MessageLookupByLibrary.simpleMessage("оценить приложение"),
    "replaceOriginal": MessageLookupByLibrary.simpleMessage(
      "заменить оригинал",
    ),
    "replaceOriginalDescription": MessageLookupByLibrary.simpleMessage(
      "сжатое видео сохранится, затем Фото попросит подтвердить удаление оригинала",
    ),
    "reportBug": MessageLookupByLibrary.simpleMessage("сообщить об ошибке"),
    "resolution": MessageLookupByLibrary.simpleMessage("разрешение"),
    "resolutionDescription": MessageLookupByLibrary.simpleMessage(
      "уменьшение разрешения сильнее всего сокращает размер",
    ),
    "resolutionReducedHdDescription": MessageLookupByLibrary.simpleMessage(
      "разрешение будет уменьшено до hd",
    ),
    "resolutionReducedSdDescription": MessageLookupByLibrary.simpleMessage(
      "разрешение будет уменьшено до sd",
    ),
    "russian": MessageLookupByLibrary.simpleMessage("русский"),
    "save": MessageLookupByLibrary.simpleMessage("сохранить"),
    "saveAsNew": MessageLookupByLibrary.simpleMessage("сохранить как новое"),
    "saveAsNewDescription": MessageLookupByLibrary.simpleMessage(
      "оставить оригинал и сохранить новое видео в галерею",
    ),
    "saveBesideOriginal": MessageLookupByLibrary.simpleMessage(
      "сохранить рядом с оригиналом",
    ),
    "saveBesideOriginalDescription": MessageLookupByLibrary.simpleMessage(
      "оставить оригинал и перенести его дату и метаданные",
    ),
    "saveOptionsTitle": MessageLookupByLibrary.simpleMessage("как сохранить"),
    "saveVideos": m5,
    "saveVideosToAlbum": MessageLookupByLibrary.simpleMessage(
      "сохранять видео в альбом",
    ),
    "saveVideosToAlbumDescription": m6,
    "saved": MessageLookupByLibrary.simpleMessage("сохранено"),
    "savedButOriginalsNotDeleted": m7,
    "savedVideosAndDeletedOriginals": m8,
    "savedVideosToGallery": m9,
    "savedWithWarnings": m10,
    "secondsRemaining": m11,
    "settings": MessageLookupByLibrary.simpleMessage("настройки"),
    "share": MessageLookupByLibrary.simpleMessage("поделиться"),
    "shareAppText": m12,
    "shareOrSave": MessageLookupByLibrary.simpleMessage(
      "поделиться или сохранить в…",
    ),
    "shareStatisticsText": m13,
    "shareWithFriends": MessageLookupByLibrary.simpleMessage(
      "поделиться с друзьями",
    ),
    "showOverheatWarning": MessageLookupByLibrary.simpleMessage(
      "показывать предупреждение о перегреве",
    ),
    "showOverheatWarningDescription": MessageLookupByLibrary.simpleMessage(
      "показывает небольшой баннер во время сжатия, когда устройство может замедлиться",
    ),
    "simpleOptions": MessageLookupByLibrary.simpleMessage("простой"),
    "skip": MessageLookupByLibrary.simpleMessage("пропустить"),
    "small": MessageLookupByLibrary.simpleMessage("маленький"),
    "smaller": MessageLookupByLibrary.simpleMessage("меньше"),
    "smallerPresetDescription": MessageLookupByLibrary.simpleMessage(
      "делает файл минимального размера",
    ),
    "spaceSavedStat": MessageLookupByLibrary.simpleMessage("места сэкономлено"),
    "statistics": MessageLookupByLibrary.simpleMessage("статистика"),
    "statisticsSinceVersion": MessageLookupByLibrary.simpleMessage(
      "статистика может быть неполной: она хранится локально и собирается только с версии 1.0.8.",
    ),
    "stay": MessageLookupByLibrary.simpleMessage("остаться"),
    "stereo": MessageLookupByLibrary.simpleMessage("стерео"),
    "system": MessageLookupByLibrary.simpleMessage("система"),
    "todo": MessageLookupByLibrary.simpleMessage("В разработке"),
    "tryAgain": MessageLookupByLibrary.simpleMessage("попробовать снова"),
    "unsavedResultsMessage": MessageLookupByLibrary.simpleMessage(
      "выйти без сохранения сжатых видео?",
    ),
    "unsavedResultsTitle": MessageLookupByLibrary.simpleMessage(
      "видео не сохранены",
    ),
    "videoBitrate": MessageLookupByLibrary.simpleMessage("битрейт видео"),
    "videoBitrateDescription": MessageLookupByLibrary.simpleMessage(
      "задайте целевой битрейт или доверьте выбор профилю качества",
    ),
    "videoPreviewUnavailable": MessageLookupByLibrary.simpleMessage(
      "предпросмотр недоступен",
    ),
    "videoProgress": m14,
    "videosCompressed": m15,
    "videosCompressedStat": MessageLookupByLibrary.simpleMessage("видео сжато"),
    "waiting": MessageLookupByLibrary.simpleMessage("ожидает"),
    "xTwitter": MessageLookupByLibrary.simpleMessage("x (twitter)"),
    "youSavedSize": m16,
  };
}
