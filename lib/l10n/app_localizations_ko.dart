// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class SKo extends S {
  SKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'khlebobul 제작';

  @override
  String get skip => '건너뛰기';

  @override
  String get next => '다음';

  @override
  String get getStarted => '시작하기';

  @override
  String get onboardingPickTitle => '동영상 선택';

  @override
  String get onboardingPickDescription =>
      '하나 이상의 동영상을 선택하세요. minimo는 로컬 파일을 사용하며 원본을 변경하지 않습니다';

  @override
  String get onboardingQualityTitle => '변경할 내용 선택';

  @override
  String get onboardingQualityDescription => '화질 프리셋을 선택하거나 해상도와 오디오를 직접 조정하세요';

  @override
  String get onboardingSaveTitle => '기본적으로 개인 정보 보호';

  @override
  String get onboardingSaveDescription =>
      '압축은 기기에서 진행되며 동영상은 어디에도 업로드되지 않습니다. 결과가 마음에 들면 작은 사본을 저장하세요';

  @override
  String get todo => '공개 예정';

  @override
  String get about => '앱 정보';

  @override
  String get aboutStory =>
      'minimo (video)는 작은 불편함에서 시작되었습니다.\n\n이 프로젝트는 모두가 모바일 기기에서 편리하고 무료로 동영상을 압축하여 저장 공간을 절약하고 소중한 순간을 보관할 수 있게 합니다.';

  @override
  String get howCompressionWorksTitle => '동영상이 작아지는 방법';

  @override
  String get howCompressionWorksBody =>
      'minimo는 동영상의 새 사본을 만들어 더 효율적으로 저장합니다. 비트레이트와 화면 크기를 낮추거나 오디오를 제거할 수 있습니다.\n\n낮은 비트레이트는 눈에 잘 띄지 않는 작은 세부 정보를 줄이고, 낮은 해상도는 프레임당 픽셀 수를 줄입니다. 둘 다 파일 크기를 줄입니다.\n\n원본 동영상은 변경되지 않으며 압축은 기기에서 진행됩니다.';

  @override
  String get openSourceNote =>
      'minimo (video)는 오픈 소스입니다. 코드를 확인하고 프로젝트를 팔로우하거나 문의하세요';

  @override
  String get rateTheApp => '앱 평가하기';

  @override
  String get shareWithFriends => '친구와 공유';

  @override
  String get reportBug => '버그 신고';

  @override
  String get bugReportBody => '어떤 문제가 발생했고 어떻게 재현할 수 있는지 알려 주세요.';

  @override
  String shareAppText(String url) {
    return '휴대폰에서 동영상을 간단히 줄여주는 minimo (video)를 사용해 보세요: $url';
  }

  @override
  String changelogTitle(String version) {
    return '$version 새 기능';
  }

  @override
  String get changelogSubtitle => '아직 확인하지 않은 업데이트 내용';

  @override
  String get changelogDone => '확인';

  @override
  String get projectWebsite => '프로젝트 웹사이트';

  @override
  String get githubRepository => 'github 저장소';

  @override
  String get githubStarPrompt => 'GitHub에서 스타로 minimo 개발을 응원해 주세요';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => '내 웹사이트';

  @override
  String get myOtherApps => '내 다른 앱';

  @override
  String get emailCopied => '이메일 복사됨';

  @override
  String get settings => '설정';

  @override
  String get statistics => '통계';

  @override
  String get videosCompressedStat => '압축한 동영상';

  @override
  String get spaceSavedStat => '절약한 공간';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'minimo (video)로 얻은 성과 🎬\n압축한 동영상: $count\n절약한 공간: $size\n\nminimo로 휴대폰의 여유 공간을 확보해 보세요: $url';
  }

  @override
  String get failedToShareStatistics => '통계를 공유하지 못했어요. 다시 시도해 주세요';

  @override
  String get statisticsSinceVersion =>
      '통계는 불완전할 수 있습니다. 기기에만 저장되며 버전 1.0.8부터 수집됩니다.';

  @override
  String addPrefix(String prefix) {
    return '\"$prefix\" 접두사 추가';
  }

  @override
  String addPrefixDescription(String prefix) {
    return '원본 파일 이름 앞에 \"$prefix\"를 추가합니다. 끄면 원본 이름을 유지합니다';
  }

  @override
  String get showOverheatWarning => '과열 경고 표시';

  @override
  String get showOverheatWarningDescription =>
      '기기가 느려질 수 있을 때 압축 중 작은 배너를 표시합니다';

  @override
  String get saveVideosToAlbum => '동영상을 앨범에 저장';

  @override
  String saveVideosToAlbumDescription(String album) {
    return '압축한 동영상을 최근 저장 항목 대신 $album 앨범에 저장합니다';
  }

  @override
  String get saveOptionsTitle => '저장 방법';

  @override
  String get saveAsNew => '새로 저장';

  @override
  String get saveAsNewDescription => '원본을 유지하고 갤러리에 새 동영상을 저장합니다';

  @override
  String get saveBesideOriginal => '원본 옆에 저장';

  @override
  String get saveBesideOriginalDescription => '원본을 유지하고 날짜와 메타데이터를 복사합니다';

  @override
  String get replaceOriginal => '원본 교체';

  @override
  String get replaceOriginalDescription =>
      '원본의 촬영 날짜와 지원되는 메타데이터를 유지합니다. 원본을 삭제하기 전에 사진 앱에서 확인을 요청합니다';

  @override
  String get preventScreenSleep => '화면 켜기';

  @override
  String get preventScreenSleepDescription => '동영상 불러오기 또는 압축 중 화면이 꺼지지 않게 합니다';

  @override
  String get clearCache => '캐시 지우기';

  @override
  String get clearCacheDescription => '앱의 임시 파일을 제거합니다. 갤러리에 저장된 동영상은 유지됩니다';

  @override
  String get holdToClearCache => '캐시를 지우려면 버튼을 길게 누르세요';

  @override
  String get cacheCleared => '캐시 지워짐';

  @override
  String get cacheClearFailed => '캐시를 지울 수 없습니다';

  @override
  String get language => '언어';

  @override
  String get languageDescription => '앱 언어를 선택하세요';

  @override
  String get darkTheme => '다크 테마';

  @override
  String get darkThemeDescription => '어두운 화면을 사용합니다';

  @override
  String get system => '시스템';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning => '기기가 뜨거워지면 압축이 느려질 수 있습니다';

  @override
  String get iosBackgroundCompressionWarning =>
      '압축 중에는 minimo를 열어 두세요. 나갔다가 돌아오면 현재 동영상이 다시 시작됩니다';

  @override
  String get targetSize => '목표 크기';

  @override
  String get perVideo => '동영상별 용량 제한';

  @override
  String skipWithinLimit(int count, int total) {
    return '동영상 $total개 중 이미 제한 용량 이내인 $count개는 건너뜁니다.';
  }

  @override
  String get allWithinLimit => '모든 동영상이 이미 제한 용량 이내입니다. 압축하려면 제한 용량을 낮추세요.';

  @override
  String get smallerTarget => '원본보다 작은 크기를 입력하세요';

  @override
  String get targetUnreachable => '지정한 용량에 맞출 수 없습니다. 더 큰 크기를 선택하세요.';

  @override
  String get positiveTarget => '0보다 큰 값을 입력하세요';

  @override
  String get quality => '화질';

  @override
  String get resolution => '해상도';

  @override
  String get high => '높음';

  @override
  String get good => '좋음';

  @override
  String get medium => '중간';

  @override
  String get low => '낮음';

  @override
  String get small => '작음';

  @override
  String get resolutionDescription => '크기를 줄여 가장 많은 공간을 절약합니다';

  @override
  String get videoBitrate => '동영상 비트레이트';

  @override
  String get videoBitrateDescription => '목표 비트레이트를 설정하거나 화질 프리셋에 맡기세요';

  @override
  String get automatic => '자동';

  @override
  String get frameRate => '프레임 속도';

  @override
  String get frameRateDescription => '출력 초당 프레임을 제한하며 더 낮은 원본 속도는 유지합니다';

  @override
  String get codec => '코덱';

  @override
  String get codecDescription =>
      'H.264는 모두 호환되며 HEVC는 더 작을 수 있지만 H.264로 대체될 수 있습니다';

  @override
  String get audio => '오디오';

  @override
  String get audioDescription => '원본 오디오를 유지하거나 제거하여 공간을 더 절약합니다';

  @override
  String get stereo => '스테레오';

  @override
  String get noAudio => '오디오 없음';

  @override
  String get original => '원본';

  @override
  String get compressed => '압축됨';

  @override
  String get simpleOptions => '간단';

  @override
  String get advancedOptions => '고급';

  @override
  String get balanced => '균형';

  @override
  String get qualityPresetDescription => '가장 많은 디테일 유지';

  @override
  String get balancedPresetDescription => '균형 잡힌 화질의 작은 파일';

  @override
  String get smallerPresetDescription => '가장 작은 파일 생성';

  @override
  String get onDeviceOpenSource => '기기에서 처리 • 오픈 소스';

  @override
  String get keepsOriginalWhenSavingsLow => '10% 미만 절약 시 원본을 유지합니다';

  @override
  String get bitrateReducedDescription => '공간을 절약하도록 비트레이트를 낮춥니다';

  @override
  String get resolutionReducedHdDescription => '해상도를 hd로 낮춥니다';

  @override
  String get resolutionReducedSdDescription => '해상도를 sd로 낮춥니다';

  @override
  String get better => '더 좋게';

  @override
  String get smaller => '더 작게';

  @override
  String get noSavingsHint => '다른 모드를 사용해 보세요 — 이 모드는 크기를 줄이지 않습니다';

  @override
  String get compress => '압축';

  @override
  String get compressing => '압축 중...';

  @override
  String get cancel => '취소';

  @override
  String get holdToCancelCompression => '압축을 취소하려면 버튼을 길게 누르세요';

  @override
  String get compressionCancelled => '압축 취소됨';

  @override
  String get unsavedResultsTitle => '동영상이 저장되지 않음';

  @override
  String get unsavedResultsMessage => '압축한 동영상을 저장하지 않고 나가시겠습니까?';

  @override
  String get leaveWithoutSaving => '저장하지 않고 나가기';

  @override
  String get stay => '머무르기';

  @override
  String get loadingExitTitle => '동영상을 아직 불러오는 중입니다';

  @override
  String get loadingExitMessage => '선택한 동영상을 불러오는 동안 나갈까요?';

  @override
  String get leave => '나가기';

  @override
  String get estimatingTimeRemaining => '남은 시간 계산 중...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '약 $count초 남음',
      one: '약 1초 남음',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '약 $count분 남음',
      one: '약 1분 남음',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => '갤러리에서';

  @override
  String get pickFromFiles => '파일에서';

  @override
  String get loadingVideos => '동영상 가져오는 중...';

  @override
  String get loadingManyVideosHint =>
      '클라우드에서 다운로드하거나 큰 파일을 복사하는 데 시간이 더 걸릴 수 있습니다';

  @override
  String get keepHdrHint =>
      '지원되는 경우 HDR 동영상은 HDR을 유지하기 위해 HEVC로 압축됩니다. 지원되지 않으면 SDR로 변환됩니다.';

  @override
  String get hdrToSdrHint => 'HDR 동영상은 SDR로 변환됩니다 — 색상이 약간 달라질 수 있습니다';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => '동영상 파일을 선택하세요';

  @override
  String get compressionComplete => '압축 완료';

  @override
  String get compressionCompleted => '압축이 완료됨';

  @override
  String get compressionFailed => '압축 실패';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return '저장 공간이 부족합니다. 약 ${needed}MB가 필요하며 ${available}MB를 사용할 수 있습니다.';
  }

  @override
  String get compressionUnsupported => '지원되지 않는 동영상 형식 또는 코덱입니다.';

  @override
  String get compressionUnreadable => '동영상을 읽을 수 없습니다.';

  @override
  String get compressionFailedDescription =>
      '이 동영상을 압축할 수 없습니다. 다시 시도하거나 다른 동영상을 선택하세요.';

  @override
  String get alreadyOptimized => '이미 최적화됨';

  @override
  String get alreadyOptimizedDescription =>
      '이 동영상은 이미 작습니다. 더 낮은 화질이나 다른 동영상을 사용하세요.';

  @override
  String get tryAgain => '다시 시도';

  @override
  String youSavedSize(String size) {
    return '$size 절약';
  }

  @override
  String get share => '공유';

  @override
  String get shareOrSave => '공유 또는 저장…';

  @override
  String get compareVideos => '비교';

  @override
  String get originalVideo => '이전';

  @override
  String get compressedVideo => '이후';

  @override
  String get hevcFallbackNotice => 'HEVC를 사용할 수 없어 이 동영상을 H.264로 저장했습니다';

  @override
  String get videoPreviewUnavailable => '미리보기 사용 불가';

  @override
  String get save => '저장';

  @override
  String get saved => '저장됨';

  @override
  String get holdToDeleteOriginals => '원본을 삭제하려면 버튼을 길게 누르세요';

  @override
  String get failedToShare => '동영상을 공유할 수 없습니다. 다시 시도하세요';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return '동영상 $saved개를 저장하고 원본 $deleted개를 삭제했습니다';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return '동영상은 저장되었지만 일부 원본을 삭제할 수 없습니다: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return '일부 문제와 함께 동영상이 저장되었습니다: $error';
  }

  @override
  String get metadataPreservationIncomplete => '일부 갤러리 메타데이터를 복사할 수 없습니다';

  @override
  String get originalDeletionFailed => '일부 원본을 삭제할 수 없습니다';

  @override
  String get waiting => '대기 중';

  @override
  String get failed => '실패';

  @override
  String videoProgress(int current, int total) {
    return '동영상 $current/$total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '동영상 $completed/$total개 압축됨';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '동영상 $count개 저장',
      one: '동영상 1개 저장',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '동영상 $count개를 갤러리에 저장했습니다',
      one: '동영상 1개를 갤러리에 저장했습니다',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => '동영상을 저장할 수 없습니다. 다시 시도하세요';

  @override
  String get photoAppPromptTitle => '사진도 압축하시나요?';

  @override
  String get photoAppDescription => '휴대폰에서 바로 사진 용량을 줄이세요';
}
