import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'local_storage.dart';

// --- THEME PROVIDER ---
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final modeStr = LocalStorage.getThemeMode();
    return _stringToThemeMode(modeStr);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await LocalStorage.setThemeMode(_themeModeToString(mode));
  }

  ThemeMode _stringToThemeMode(String mode) {
    if (mode == 'light') return ThemeMode.light;
    if (mode == 'dark') return ThemeMode.dark;
    return ThemeMode.system;
  }

  String _themeModeToString(ThemeMode mode) {
    if (mode == ThemeMode.light) return 'light';
    if (mode == ThemeMode.dark) return 'dark';
    return 'system';
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);


// --- BOOKMARKS PROVIDER ---
class BookmarksNotifier extends Notifier<List<String>> {
  @override
  List<String> build() {
    return LocalStorage.getBookmarks();
  }

  Future<void> toggleBookmark(String lessonId) async {
    await LocalStorage.toggleBookmark(lessonId);
    state = LocalStorage.getBookmarks();
  }

  bool isBookmarked(String lessonId) {
    return state.contains(lessonId);
  }

  void clearBookmarks() {
    state = [];
  }
}

final bookmarksProvider = NotifierProvider<BookmarksNotifier, List<String>>(BookmarksNotifier.new);


// --- PROGRESS PROVIDER ---
class ProgressNotifier extends Notifier<List<String>> {
  @override
  List<String> build() {
    return LocalStorage.getCompletedLessons();
  }

  Future<void> completeLesson(String lessonId) async {
    await LocalStorage.completeLesson(lessonId);
    state = LocalStorage.getCompletedLessons();
  }

  double getModuleProgress(List<String> lessonIds) {
    if (lessonIds.isEmpty) return 0.0;
    int count = 0;
    for (final id in lessonIds) {
      if (state.contains(id)) {
        count++;
      }
    }
    return count / lessonIds.length;
  }

  void clearProgress() {
    state = [];
  }
}

final progressProvider = NotifierProvider<ProgressNotifier, List<String>>(ProgressNotifier.new);


// --- RECENTS PROVIDER ---
class RecentsNotifier extends Notifier<List<String>> {
  @override
  List<String> build() {
    return LocalStorage.getRecentLessons();
  }

  Future<void> addRecent(String lessonId) async {
    await LocalStorage.addRecentLesson(lessonId);
    state = LocalStorage.getRecentLessons();
  }

  void clearRecents() {
    state = [];
  }
}

final recentsProvider = NotifierProvider<RecentsNotifier, List<String>>(RecentsNotifier.new);


// --- QUIZ SCORES PROVIDER ---
class QuizScoresNotifier extends Notifier<Map<String, int>> {
  @override
  Map<String, int> build() {
    return LocalStorage.getQuizScores();
  }

  Future<void> saveScore(String quizId, int score) async {
    await LocalStorage.saveQuizScore(quizId, score);
    state = LocalStorage.getQuizScores();
  }

  int? getScore(String quizId) {
    return state[quizId];
  }

  void clearScores() {
    state = {};
  }
}

typedef QuizScoresMap = Map<String, int>;
final quizScoresProvider = NotifierProvider<QuizScoresNotifier, QuizScoresMap>(QuizScoresNotifier.new);


// --- WIPE APP STATE HELPER ---
final wipeAppStateProvider = Provider((ref) {
  return () async {
    await LocalStorage.clearAll();
    await ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.system);
    ref.read(bookmarksProvider.notifier).clearBookmarks();
    ref.read(progressProvider.notifier).clearProgress();
    ref.read(recentsProvider.notifier).clearRecents();
    ref.read(quizScoresProvider.notifier).clearScores();
  };
});
