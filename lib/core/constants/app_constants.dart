import 'package:flutter/material.dart';

class AppConstants {
  // Spacings
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Border Radii
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 20.0;
  static const double radiusXl = 30.0;

  // Animations
  static const Duration animShort = Duration(milliseconds: 200);
  static const Duration animMedium = Duration(milliseconds: 400);
  static const Duration animLong = Duration(milliseconds: 800);

  // Local Storage Keys
  static const String keyThemeMode = 'settings_theme_mode';
  static const String keyBookmarks = 'user_bookmarks';
  static const String keyProgress = 'user_progress';
  static const String keyRecents = 'user_recently_viewed';
  static const String keyQuizScores = 'user_quiz_scores';

  // Responsive Breakpoints
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= 600;
  }
}
