import 'package:rate_my_app/rate_my_app.dart' show RateMyApp;
import 'package:shared_preferences/shared_preferences.dart';

enum CompressionPrompt { none, review, photoApp, githubStar }

class ReviewService {
  static const _successfulConversionsKey = 'review_successful_conversions';
  static const _photoConversionsKey = 'photo_app_successful_conversions';
  static const _lastReviewRequestDateKey = 'review_last_request_date';
  static const _lastPhotoPromptDateKey = 'photo_app_last_prompt_date';
  static const _successfulConversionsToShowReview = 2;
  static const _successfulConversionsToShowPhotoApp = 3;
  static const _monthsBetweenReviews = 3;

  static const _githubRunsKey = 'github_star_successful_runs';
  static const _githubShownKey = 'github_star_prompt_shown';
  static const _runsToShowGithub = 7;

  static final instance = ReviewService();
  static const _rateMyApp = RateMyApp.customConditions(
    appStoreIdentifier: '6787456951',
    googlePlayIdentifier: 'com.khlebobul.minimo_video',
    conditions: [],
  );

  final Future<bool> Function() _isAvailable;
  final Future<void> Function() _requestReview;
  final DateTime Function() _now;

  ReviewService({
    Future<bool> Function()? isAvailable,
    Future<void> Function()? requestReview,
    DateTime Function()? now,
  }) : _isAvailable =
           isAvailable ??
           (() async =>
               await _rateMyApp.isNativeReviewDialogSupported ?? false),
       _requestReview = requestReview ?? _rateMyApp.launchNativeReviewDialog,
       _now = now ?? DateTime.now;

  Future<CompressionPrompt> onSuccessfulConversions(int count) async {
    if (count <= 0) return CompressionPrompt.none;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _successfulConversionsKey,
      (prefs.getInt(_successfulConversionsKey) ?? 0) + count,
    );
    await prefs.setInt(
      _photoConversionsKey,
      (prefs.getInt(_photoConversionsKey) ?? 0) + count,
    );
    final githubShown = prefs.getBool(_githubShownKey) ?? false;
    final runs = (prefs.getInt(_githubRunsKey) ?? 0) + 1;
    if (!githubShown && runs <= _runsToShowGithub) {
      await prefs.setInt(_githubRunsKey, runs);
    }
    final prompt = await _showPromptIfAllowed(prefs);
    if (prompt == CompressionPrompt.none &&
        !githubShown &&
        runs >= _runsToShowGithub) {
      return CompressionPrompt.githubStar;
    }
    return prompt;
  }

  Future<void> markGithubPromptShown() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_githubShownKey, true);
  }

  Future<CompressionPrompt> _showPromptIfAllowed(
    SharedPreferences prefs,
  ) async {
    final lastReview = DateTime.tryParse(
      prefs.getString(_lastReviewRequestDateKey) ?? '',
    );
    final lastPhoto = DateTime.tryParse(
      prefs.getString(_lastPhotoPromptDateKey) ?? '',
    );
    if (lastReview != null &&
        (lastPhoto == null || lastReview.isAfter(lastPhoto)) &&
        (prefs.getInt(_photoConversionsKey) ?? 0) >=
            _successfulConversionsToShowPhotoApp &&
        (lastPhoto == null ||
            _now().difference(lastPhoto).inDays ~/ 30 >=
                _monthsBetweenReviews)) {
      await prefs.setString(_lastPhotoPromptDateKey, _now().toIso8601String());
      await prefs.setInt(_photoConversionsKey, 0);
      return CompressionPrompt.photoApp;
    }

    if ((prefs.getInt(_successfulConversionsKey) ?? 0) <
            _successfulConversionsToShowReview ||
        (lastReview != null &&
            _now().difference(lastReview).inDays ~/ 30 <
                _monthsBetweenReviews)) {
      return CompressionPrompt.none;
    }
    if (!await _isAvailable()) return CompressionPrompt.none;

    try {
      await _requestReview();
      await prefs.setString(
        _lastReviewRequestDateKey,
        _now().toIso8601String(),
      );
      await prefs.setInt(_successfulConversionsKey, 0);
      return CompressionPrompt.review;
    } catch (_) {
      return CompressionPrompt.none;
    }
  }
}
