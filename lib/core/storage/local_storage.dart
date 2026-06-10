import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class LocalStorage {
  static late final SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Theme settings
  static Future<void> setThemeMode(String mode) async {
    await _prefs.setString(AppConstants.keyThemeMode, mode);
  }

  static String getThemeMode() {
    return _prefs.getString(AppConstants.keyThemeMode) ?? 'system';
  }

  // Bookmarks
  static Future<void> toggleBookmark(String lessonId) async {
    final bookmarks = getBookmarks();
    if (bookmarks.contains(lessonId)) {
      bookmarks.remove(lessonId);
    } else {
      bookmarks.add(lessonId);
    }
    await _prefs.setStringList(AppConstants.keyBookmarks, bookmarks);
  }

  static List<String> getBookmarks() {
    return _prefs.getStringList(AppConstants.keyBookmarks) ?? [];
  }

  static bool isBookmarked(String lessonId) {
    return getBookmarks().contains(lessonId);
  }

  // Progress tracking
  static Future<void> completeLesson(String lessonId) async {
    final progress = getCompletedLessons();
    if (!progress.contains(lessonId)) {
      progress.add(lessonId);
      await _prefs.setStringList(AppConstants.keyProgress, progress);
    }
  }

  static List<String> getCompletedLessons() {
    return _prefs.getStringList(AppConstants.keyProgress) ?? [];
  }

  static double getModuleProgress(List<String> lessonIds) {
    if (lessonIds.isEmpty) return 0.0;
    final completed = getCompletedLessons();
    int count = 0;
    for (final id in lessonIds) {
      if (completed.contains(id)) {
        count++;
      }
    }
    return count / lessonIds.length;
  }

  // Recently viewed
  static Future<void> addRecentLesson(String lessonId) async {
    final recents = getRecentLessons();
    recents.remove(lessonId); // Remove if exists to push to front
    recents.insert(0, lessonId);
    if (recents.length > 5) {
      recents.removeLast();
    }
    await _prefs.setStringList(AppConstants.keyRecents, recents);
  }

  static List<String> getRecentLessons() {
    return _prefs.getStringList(AppConstants.keyRecents) ?? [];
  }

  // Quiz Scores
  static Future<void> saveQuizScore(String quizId, int score) async {
    final scoresJson = _prefs.getString(AppConstants.keyQuizScores) ?? '{}';
    final Map<String, dynamic> scores = jsonDecode(scoresJson);
    scores[quizId] = score;
    await _prefs.setString(AppConstants.keyQuizScores, jsonEncode(scores));
  }

  static Map<String, int> getQuizScores() {
    final scoresJson = _prefs.getString(AppConstants.keyQuizScores) ?? '{}';
    try {
      final Map<String, dynamic> decoded = jsonDecode(scoresJson);
      return decoded.map((key, value) => MapEntry(key, value as int));
    } catch (_) {
      return {};
    }
  }

  static int? getQuizScore(String quizId) {
    return getQuizScores()[quizId];
  }

  // Privacy: Wipe all data
  static Future<void> clearAll() async {
    await _prefs.clear();
  }
}
