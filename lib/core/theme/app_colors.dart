import 'package:flutter/material.dart';

class AppColors {
  // Dark Palette (Primary Design Philosophy)
  static const Color obsidianBg = Color(0xFF0F1115);
  static const Color midnightSurface = Color(0xFF161920);
  static const Color deepSlate = Color(0xFF222630);
  static const Color brassAccent = Color(0xFFE5C158);
  static const Color lightBrass = Color(0xFFF3D97F);
  static const Color deepBronze = Color(0xFF8C6239);
  
  // Light Palette
  static const Color alabasterBg = Color(0xFFFAF9F6);
  static const Color parchmentSurface = Color(0xFFF2EFE9);
  static const Color softClay = Color(0xFFE8E3D9);
  static const Color primaryBronze = Color(0xFF6B4E31);
  static const Color charcoalText = Color(0xFF2B2B2B);

  // Status Colors (Universal)
  static const Color correctGreen = Color(0xFF4EAF70);
  static const Color errorRed = Color(0xFFD9534F);
  static const Color warningOrange = Color(0xFFF39C12);
  static const Color infoBlue = Color(0xFF3498DB);

  // Helper gradients
  static const Gradient darkGlassGradient = LinearGradient(
    colors: [
      Color(0x1AFFFFFF),
      Color(0x05FFFFFF),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient goldGradient = LinearGradient(
    colors: [
      brassAccent,
      Color(0xFFF1C40F),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
