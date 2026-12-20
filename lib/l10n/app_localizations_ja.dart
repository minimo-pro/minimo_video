// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class SJa extends S {
  SJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'khlebobul 作';

  @override
  String get skip => 'スキップ';

  @override
  String get next => '次へ';

  @override
  String get getStarted => '始める';

  @override
  String get onboardingPickTitle => '動画を選択';

  @override
  String get onboardingPickDescription =>
      '1本または複数の動画を選択します。minimoはローカルファイルを使用し、元の動画は変更しません';

  @override
  String get onboardingQualityTitle => '変更内容を選択';

  @override
  String get onboardingQualityDescription => '画質プリセットを選ぶか、解像度と音声を手動で調整します';

  @override
  String get onboardingSaveTitle => 'プライバシーを優先';

  @override
  String get onboardingSaveDescription =>
      '圧縮はデバイス上で行われ、動画はどこにもアップロードされません。結果に満足したら小さいコピーを保存します';

  @override
  String get todo => '近日公開';

  @override
  String get about => 'このアプリについて';

  @override
  String get aboutStory =>
      'minimo (video)は、ちょっとした不満から生まれました。\n\nこのプロジェクトは、モバイルデバイス上で動画を簡単かつ無料で圧縮し、容量を節約しながら大切な瞬間を残せるようにします。';

  @override
  String get howCompressionWorksTitle => '動画が小さくなる仕組み';

  @override
  String get howCompressionWorksBody =>
      'minimoは動画の新しいコピーを作成し、より効率的に保存します。ビットレートや画面サイズを下げたり、音声を削除できます。\n\nビットレートが低いと目立ちにくい細部が減り、解像度が低いとフレームごとの画素数が減ります。どちらもファイルを小さくします。\n\n元の動画は変更されず、圧縮はデバイス上で行われます。';

  @override
  String get openSourceNote =>
      'minimo (video)はオープンソースです。コードの確認、プロジェクトのフォロー、お問い合わせができます';

  @override
  String get rateTheApp => 'アプリを評価';

  @override
  String get shareWithFriends => '友達と共有';

  @override
  String get reportBug => '不具合を報告';

  @override
  String get bugReportBody => '発生した内容と再現手順を教えてください。';

  @override
  String shareAppText(String url) {
    return 'スマホの動画を簡単に小さくできるminimo (video)を試してみてください: $url';
  }

  @override
  String changelogTitle(String version) {
    return '$versionの新機能';
  }

  @override
  String get changelogSubtitle => 'まだ確認していない更新内容';

  @override
  String get changelogDone => '了解';

  @override
  String get projectWebsite => 'プロジェクトサイト';

  @override
  String get githubRepository => 'githubリポジトリ';

  @override
  String get githubStarPrompt => 'GitHub のスターで minimo の開発を応援しませんか？';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => '私のサイト';

  @override
  String get myOtherApps => 'その他のアプリ';

  @override
  String get emailCopied => 'メールアドレスをコピーしました';

  @override
  String get settings => '設定';

  @override
  String get statistics => '統計';

  @override
  String get videosCompressedStat => '圧縮した動画';

  @override
  String get spaceSavedStat => '節約した容量';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'minimo (video) での成果 🎬\n圧縮した動画：$count\n節約した容量：$size\n\nminimo を試して、スマホの空き容量を増やそう：$url';
  }

  @override
  String get failedToShareStatistics => '統計を共有できませんでした。もう一度お試しください';

  @override
  String get statisticsSinceVersion =>
      '統計は完全でない場合があります。端末内にのみ保存され、バージョン1.0.8以降に収集されたものです。';

  @override
  String addPrefix(String prefix) {
    return '\"$prefix\"接頭辞を追加';
  }

  @override
  String addPrefixDescription(String prefix) {
    return '元のファイル名の前に\"$prefix\"を追加します。オフにすると元の名前を保持します';
  }

  @override
  String get showOverheatWarning => '過熱警告を表示';

  @override
  String get showOverheatWarningDescription => 'デバイスが遅くなる可能性があるときに小さなバナーを表示します';

  @override
  String get saveVideosToAlbum => '動画をアルバムに保存';

  @override
  String saveVideosToAlbumDescription(String album) {
    return '圧縮した動画を最近の項目ではなく$albumアルバムに保存します';
  }

  @override
  String get saveOptionsTitle => '保存方法';

  @override
  String get saveAsNew => '新規保存';

  @override
  String get saveAsNewDescription => '元の動画を残し、新しい動画をギャラリーに保存します';

  @override
  String get saveBesideOriginal => '元の動画の横に保存';

  @override
  String get saveBesideOriginalDescription => '元の動画を残し、日付とメタデータをコピーします';

  @override
  String get replaceOriginal => '元の動画を置き換え';

  @override
  String get replaceOriginalDescription =>
      '元の動画の撮影日と対応するメタデータを保持します。元の動画を削除する前に「写真」で確認を求められます';

  @override
  String get preventScreenSleep => '画面をオンのままにする';

  @override
  String get preventScreenSleepDescription => '動画の読み込みまたは圧縮中に画面がスリープしないようにします';

  @override
  String get clearCache => 'キャッシュを消去';

  @override
  String get clearCacheDescription => 'アプリの一時ファイルを削除します。ギャラリーの動画は残ります';

  @override
  String get holdToClearCache => 'ボタンを長押ししてキャッシュを消去';

  @override
  String get cacheCleared => 'キャッシュを消去しました';

  @override
  String get cacheClearFailed => 'キャッシュを消去できません';

  @override
  String get language => '言語';

  @override
  String get languageDescription => 'アプリの言語を選択';

  @override
  String get darkTheme => 'ダークテーマ';

  @override
  String get darkThemeDescription => '暗い外観を使用';

  @override
  String get system => 'システム';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning => 'デバイスが熱くなると圧縮が遅くなることがあります';

  @override
  String get iosBackgroundCompressionWarning =>
      '圧縮中はminimoを開いたままにしてください。移動すると戻ったときに現在の動画が最初から始まります';

  @override
  String get targetSize => '目標サイズ';

  @override
  String get perVideo => '動画ごとの上限';

  @override
  String skipWithinLimit(int count, int total) {
    return '$total本のうち、すでに上限以下の$count本はスキップします。';
  }

  @override
  String get allWithinLimit => 'すべての動画がすでに上限以下です。圧縮するには上限を下げてください。';

  @override
  String get smallerTarget => '元のサイズより小さい値を入力してください';

  @override
  String get targetUnreachable => '指定したサイズに収まりませんでした。上限を大きくしてください。';

  @override
  String get positiveTarget => '0より大きい値を入力してください';

  @override
  String get quality => '画質';

  @override
  String get resolution => '解像度';

  @override
  String get high => '高';

  @override
  String get good => '良好';

  @override
  String get medium => '中';

  @override
  String get low => '低';

  @override
  String get small => '小';

  @override
  String get resolutionDescription => '寸法を下げると容量を最も節約できます';

  @override
  String get videoBitrate => '動画ビットレート';

  @override
  String get videoBitrateDescription => '目標ビットレートを設定するか、画質プリセットに任せます';

  @override
  String get automatic => '自動';

  @override
  String get frameRate => 'フレームレート';

  @override
  String get frameRateDescription => '出力の1秒あたりのフレーム数を制限し、低い元レートは変更しません';

  @override
  String get codec => 'コーデック';

  @override
  String get codecDescription => 'H.264は幅広く対応し、HEVCは小さくできますがH.264に切り替わることがあります';

  @override
  String get audio => '音声';

  @override
  String get audioDescription => '元の音声を残すか、削除して容量を節約します';

  @override
  String get stereo => 'ステレオ';

  @override
  String get noAudio => '音声なし';

  @override
  String get original => 'オリジナル';

  @override
  String get compressed => '圧縮済み';

  @override
  String get simpleOptions => 'シンプル';

  @override
  String get advancedOptions => '詳細';

  @override
  String get balanced => 'バランス';

  @override
  String get qualityPresetDescription => '細部を最も残す';

  @override
  String get balancedPresetDescription => '見た目を保ってファイルを小さく';

  @override
  String get smallerPresetDescription => '最小のファイルにする';

  @override
  String get onDeviceOpenSource => '端末上で処理 • オープンソース';

  @override
  String get keepsOriginalWhenSavingsLow => '10%未満しか節約できない場合は元の動画を残します';

  @override
  String get bitrateReducedDescription => '容量節約のためビットレートを下げます';

  @override
  String get resolutionReducedHdDescription => '解像度をhdに下げます';

  @override
  String get resolutionReducedSdDescription => '解像度をsdに下げます';

  @override
  String get better => '高品質';

  @override
  String get smaller => '小さい';

  @override
  String get noSavingsHint => '別のモードをお試しください — これでは小さくなりません';

  @override
  String get compress => '圧縮';

  @override
  String get compressing => '圧縮中...';

  @override
  String get cancel => 'キャンセル';

  @override
  String get holdToCancelCompression => 'ボタンを長押しして圧縮をキャンセル';

  @override
  String get compressionCancelled => '圧縮をキャンセルしました';

  @override
  String get unsavedResultsTitle => '動画が保存されていません';

  @override
  String get unsavedResultsMessage => '圧縮動画を保存せずに終了しますか？';

  @override
  String get leaveWithoutSaving => '保存せずに終了';

  @override
  String get stay => '戻る';

  @override
  String get loadingExitTitle => '動画を読み込み中です';

  @override
  String get loadingExitMessage => '選択した動画の読み込み中に終了しますか？';

  @override
  String get leave => '終了';

  @override
  String get estimatingTimeRemaining => '残り時間を計算中...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り約$count秒',
      one: '残り約1秒',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り約$count分',
      one: '残り約1分',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'ギャラリーから';

  @override
  String get pickFromFiles => 'ファイルから';

  @override
  String get loadingVideos => '動画を読み込み中...';

  @override
  String get loadingManyVideosHint =>
      'クラウドからのダウンロードや大きなファイルのコピーには時間がかかる場合があります';

  @override
  String get keepHdrHint => '対応している場合は、HEVC で HDR を保持します。それ以外の場合は SDR に変換します。';

  @override
  String get hdrToSdrHint => 'HDR 動画は SDR に変換されます — 色味が少し変わる場合があります';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => '動画ファイルを選択してください';

  @override
  String get compressionComplete => '圧縮完了';

  @override
  String get compressionCompleted => '圧縮が完了しました';

  @override
  String get compressionFailed => '圧縮に失敗しました';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return '空き容量が不足しています。約${needed}MB必要ですが、空きは${available}MBです。';
  }

  @override
  String get compressionUnsupported => '動画形式またはコーデックがサポートされていません。';

  @override
  String get compressionUnreadable => '動画を読み込めませんでした。';

  @override
  String get compressionFailedDescription =>
      'この動画を圧縮できませんでした。再試行するか別の動画を選択してください。';

  @override
  String get alreadyOptimized => '最適化済み';

  @override
  String get alreadyOptimizedDescription =>
      'この動画はすでに小さいです。画質を下げるか別の動画を選択してください。';

  @override
  String get tryAgain => '再試行';

  @override
  String youSavedSize(String size) {
    return '$size節約しました';
  }

  @override
  String get share => '共有';

  @override
  String get shareOrSave => '共有または保存先…';

  @override
  String get compareVideos => '比較';

  @override
  String get originalVideo => '圧縮前';

  @override
  String get compressedVideo => '圧縮後';

  @override
  String get hevcFallbackNotice => 'HEVCが使用できないため、この動画はH.264で保存されました';

  @override
  String get videoPreviewUnavailable => 'プレビューできません';

  @override
  String get save => '保存';

  @override
  String get saved => '保存済み';

  @override
  String get holdToDeleteOriginals => 'ボタンを長押しして元の動画を削除';

  @override
  String get failedToShare => '動画を共有できません。再試行してください';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return '$saved本の動画を保存し、$deleted本の元動画を削除しました';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return '動画は保存されましたが、一部の元動画を削除できませんでした: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return '問題がある状態で動画を保存しました: $error';
  }

  @override
  String get metadataPreservationIncomplete => '一部のギャラリーメタデータをコピーできませんでした';

  @override
  String get originalDeletionFailed => '一部の元動画を削除できませんでした';

  @override
  String get waiting => '待機中';

  @override
  String get failed => '失敗';

  @override
  String videoProgress(int current, int total) {
    return '$total本中$current本目';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '$total本中$completed本を圧縮';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count本の動画を保存',
      one: '1本の動画を保存',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count本の動画をギャラリーに保存しました',
      one: '1本の動画をギャラリーに保存しました',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => '動画を保存できません。再試行してください';

  @override
  String get photoAppPromptTitle => '写真も圧縮しますか？';

  @override
  String get photoAppDescription => '写真をスマートフォンで手軽に圧縮';
}
