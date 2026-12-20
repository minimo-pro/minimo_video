// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class SZh extends S {
  SZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'khlebobul 制作';

  @override
  String get skip => '跳过';

  @override
  String get next => '下一步';

  @override
  String get getStarted => '开始';

  @override
  String get onboardingPickTitle => '选择视频';

  @override
  String get onboardingPickDescription => '选择一个或多个视频。minimo 处理本地文件，不会修改原视频';

  @override
  String get onboardingQualityTitle => '选择要更改的内容';

  @override
  String get onboardingQualityDescription => '选择质量预设，或手动调整分辨率和音频';

  @override
  String get onboardingSaveTitle => '默认保护隐私';

  @override
  String get onboardingSaveDescription => '压缩在设备上完成，视频不会上传。对结果满意后保存较小的副本';

  @override
  String get todo => '即将推出';

  @override
  String get about => '关于';

  @override
  String get aboutStory =>
      'minimo (video) 源于一个简单的困扰。\n\n本项目让每个人都能在移动设备上方便、免费地压缩视频，节省空间并留住重要时刻。';

  @override
  String get howCompressionWorksTitle => '视频如何变小';

  @override
  String get howCompressionWorksBody =>
      'minimo 会创建视频的新副本，并以更高效的方式存储。它可以降低码率、缩小画面，或按需移除音频。\n\n较低码率会减少难以察觉的细小细节。较低分辨率会减少每帧像素。两者都能缩小文件。\n\n原视频保持不变，压缩在设备上完成。';

  @override
  String get openSourceNote => 'minimo (video) 是开源项目。查看代码、关注项目或与我联系';

  @override
  String get rateTheApp => '为应用评分';

  @override
  String get shareWithFriends => '分享给朋友';

  @override
  String get reportBug => '报告问题';

  @override
  String get bugReportBody => '请描述发生了什么，以及如何重现问题。';

  @override
  String shareAppText(String url) {
    return '试试 minimo (video)，轻松缩小手机视频：$url';
  }

  @override
  String changelogTitle(String version) {
    return '$version 新功能';
  }

  @override
  String get changelogSubtitle => '你尚未查看的更新内容';

  @override
  String get changelogDone => '知道了';

  @override
  String get projectWebsite => '项目网站';

  @override
  String get githubRepository => 'github 仓库';

  @override
  String get githubStarPrompt => '在 GitHub 上给 minimo 点颗星，支持项目开发';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => '我的网站';

  @override
  String get myOtherApps => '我的其他应用';

  @override
  String get emailCopied => '邮箱已复制';

  @override
  String get settings => '设置';

  @override
  String get statistics => '统计';

  @override
  String get videosCompressedStat => '已压缩视频';

  @override
  String get spaceSavedStat => '已节省空间';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return '我使用 minimo (video) 的成果 🎬\n已压缩视频：$count\n已节省空间：$size\n\n试试 minimo，为手机腾出空间：$url';
  }

  @override
  String get failedToShareStatistics => '无法分享统计数据，请重试';

  @override
  String get statisticsSinceVersion => '统计数据可能不完整：数据仅存储在本机，并从 1.0.8 版本开始收集。';

  @override
  String addPrefix(String prefix) {
    return '添加 \"$prefix\" 前缀';
  }

  @override
  String addPrefixDescription(String prefix) {
    return '在原文件名前添加 \"$prefix\"。关闭后保留原文件名';
  }

  @override
  String get showOverheatWarning => '显示过热警告';

  @override
  String get showOverheatWarningDescription => '设备可能因发热变慢时，在压缩期间显示小提示';

  @override
  String get saveVideosToAlbum => '将视频保存到相册';

  @override
  String saveVideosToAlbumDescription(String album) {
    return '将压缩后的视频保存到 $album 相册，而非最近保存';
  }

  @override
  String get saveOptionsTitle => '保存方式';

  @override
  String get saveAsNew => '保存为新视频';

  @override
  String get saveAsNewDescription => '保留原视频，并在图库中保存新视频';

  @override
  String get saveBesideOriginal => '保存在原视频旁';

  @override
  String get saveBesideOriginalDescription => '保留原视频，并复制其日期和元数据';

  @override
  String get replaceOriginal => '替换原视频';

  @override
  String get replaceOriginalDescription => '保留原视频的拍摄日期和支持的元数据。删除原视频前，“照片”会要求确认';

  @override
  String get preventScreenSleep => '保持屏幕亮起';

  @override
  String get preventScreenSleepDescription => '在加载或压缩视频时防止屏幕休眠';

  @override
  String get clearCache => '清除缓存';

  @override
  String get clearCacheDescription => '删除应用临时文件。已保存到图库的视频不受影响';

  @override
  String get holdToClearCache => '长按按钮清除缓存';

  @override
  String get cacheCleared => '缓存已清除';

  @override
  String get cacheClearFailed => '无法清除缓存';

  @override
  String get language => '语言';

  @override
  String get languageDescription => '选择应用语言';

  @override
  String get darkTheme => '深色主题';

  @override
  String get darkThemeDescription => '使用深色外观';

  @override
  String get system => '跟随系统';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning => '设备发热时，压缩可能变慢';

  @override
  String get iosBackgroundCompressionWarning =>
      '压缩时请保持 minimo 打开。如果离开，返回时当前视频将重新开始';

  @override
  String get targetSize => '目标大小';

  @override
  String get perVideo => '每个视频的大小上限';

  @override
  String skipWithinLimit(int count, int total) {
    return '共 $total 个视频，将跳过已符合大小限制的 $count 个。';
  }

  @override
  String get allWithinLimit => '所有视频都已符合大小限制。请调低上限以进行压缩。';

  @override
  String get smallerTarget => '请输入更小的大小';

  @override
  String get targetUnreachable => '无法压缩到指定大小，请调高大小上限。';

  @override
  String get positiveTarget => '请输入大于零的值';

  @override
  String get quality => '质量';

  @override
  String get resolution => '分辨率';

  @override
  String get high => '高';

  @override
  String get good => '较好';

  @override
  String get medium => '中';

  @override
  String get low => '低';

  @override
  String get small => '小';

  @override
  String get resolutionDescription => '降低尺寸可最大幅度节省空间';

  @override
  String get videoBitrate => '视频码率';

  @override
  String get videoBitrateDescription => '设置目标码率，或由质量预设选择';

  @override
  String get automatic => '自动';

  @override
  String get frameRate => '帧率';

  @override
  String get frameRateDescription => '限制输出帧率；较低的源帧率保持不变';

  @override
  String get codec => '编解码器';

  @override
  String get codecDescription => 'H.264 兼容性最好；HEVC 可能更小，但可能回退到 H.264';

  @override
  String get audio => '音频';

  @override
  String get audioDescription => '保留原音频，或移除音频以节省更多空间';

  @override
  String get stereo => '立体声';

  @override
  String get noAudio => '无音频';

  @override
  String get original => '原始';

  @override
  String get compressed => '已压缩';

  @override
  String get simpleOptions => '简单';

  @override
  String get advancedOptions => '高级';

  @override
  String get balanced => '均衡';

  @override
  String get qualityPresetDescription => '保留最多细节';

  @override
  String get balancedPresetDescription => '文件更小，画质均衡';

  @override
  String get smallerPresetDescription => '生成最小文件';

  @override
  String get onDeviceOpenSource => '仅在设备上处理 • 开源';

  @override
  String get keepsOriginalWhenSavingsLow => '节省不足 10% 时保留原视频';

  @override
  String get bitrateReducedDescription => '将降低码率以节省空间';

  @override
  String get resolutionReducedHdDescription => '分辨率将降低到 hd';

  @override
  String get resolutionReducedSdDescription => '分辨率将降低到 sd';

  @override
  String get better => '更好';

  @override
  String get smaller => '更小';

  @override
  String get noSavingsHint => '请尝试其他模式 — 此模式不会缩小文件';

  @override
  String get compress => '压缩';

  @override
  String get compressing => '正在压缩...';

  @override
  String get cancel => '取消';

  @override
  String get holdToCancelCompression => '长按按钮取消压缩';

  @override
  String get compressionCancelled => '压缩已取消';

  @override
  String get unsavedResultsTitle => '视频未保存';

  @override
  String get unsavedResultsMessage => '不保存压缩视频就离开？';

  @override
  String get leaveWithoutSaving => '不保存并离开';

  @override
  String get stay => '留下';

  @override
  String get loadingExitTitle => '视频仍在加载';

  @override
  String get loadingExitMessage => '要在所选视频仍在加载时退出吗？';

  @override
  String get leave => '退出';

  @override
  String get estimatingTimeRemaining => '正在估算剩余时间...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '约剩 $count 秒',
      one: '约剩 1 秒',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '约剩 $count 分钟',
      one: '约剩 1 分钟',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => '从图库选择';

  @override
  String get pickFromFiles => '从文件选择';

  @override
  String get loadingVideos => '正在导入视频...';

  @override
  String get loadingManyVideosHint => '从云存储下载或复制大文件可能需要更长时间';

  @override
  String get keepHdrHint => '在支持的设备上，HDR 视频使用 HEVC 编码以保留 HDR，否则将转换为 SDR。';

  @override
  String get hdrToSdrHint => 'HDR 视频将转换为 SDR — 颜色可能会略有变化';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => '请选择视频文件';

  @override
  String get compressionComplete => '压缩完成';

  @override
  String get compressionCompleted => '压缩已完成';

  @override
  String get compressionFailed => '压缩失败';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return '存储空间不足。约需 $needed MB，可用 $available MB。';
  }

  @override
  String get compressionUnsupported => '不支持此视频格式或编解码器。';

  @override
  String get compressionUnreadable => '无法读取视频。';

  @override
  String get compressionFailedDescription => '无法压缩此视频。请重试或选择其他视频。';

  @override
  String get alreadyOptimized => '已优化';

  @override
  String get alreadyOptimizedDescription => '此视频已经很小。请尝试较低质量或其他视频。';

  @override
  String get tryAgain => '重试';

  @override
  String youSavedSize(String size) {
    return '已节省 $size';
  }

  @override
  String get share => '分享';

  @override
  String get shareOrSave => '分享或保存到…';

  @override
  String get compareVideos => '比较';

  @override
  String get originalVideo => '压缩前';

  @override
  String get compressedVideo => '压缩后';

  @override
  String get hevcFallbackNotice => 'HEVC 不可用，此视频已以 H.264 保存';

  @override
  String get videoPreviewUnavailable => '预览不可用';

  @override
  String get save => '保存';

  @override
  String get saved => '已保存';

  @override
  String get holdToDeleteOriginals => '长按按钮删除原视频';

  @override
  String get failedToShare => '无法分享视频。请重试';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return '已保存 $saved 个视频，删除 $deleted 个原视频';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return '视频已保存，但部分原视频无法删除：$error';
  }

  @override
  String savedWithWarnings(String error) {
    return '视频已保存，但存在问题：$error';
  }

  @override
  String get metadataPreservationIncomplete => '部分图库元数据无法复制';

  @override
  String get originalDeletionFailed => '部分原视频无法删除';

  @override
  String get waiting => '等待中';

  @override
  String get failed => '失败';

  @override
  String videoProgress(int current, int total) {
    return '第 $current 个，共 $total 个视频';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '已压缩 $completed/$total 个视频';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保存 $count 个视频',
      one: '保存 1 个视频',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 个视频保存到图库',
      one: '已将 1 个视频保存到图库',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => '无法保存视频。请重试';

  @override
  String get photoAppPromptTitle => '也想压缩照片？';

  @override
  String get photoAppDescription => '直接在手机上压缩照片';
}
