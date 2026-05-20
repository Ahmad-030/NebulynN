import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const babyBlue    = Color(0xFFADD8E6);
  static const softPurple  = Color(0xFFB39DDB);
  static const whiteGlow   = Color(0xFFF0F4FF);
  static const lightPink   = Color(0xFFFFB3C6);
  static const skyCyan     = Color(0xFF87CEEB);
  static const deepCosmic  = Color(0xFF1A1035);
  static const starGold    = Color(0xFFFFD700);
  static const meteorRed   = Color(0xFFFF6B6B);
  static const cosmicWhite = Color(0xFFFFFFFF);
  static const glowBlue    = Color(0xFF64B5F6);

  // Gradient presets
  static const cosmicGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFB39DDB),
      Color(0xFFADD8E6),
      Color(0xFFFFB3C6),
    ],
  );

  static const menuGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x88B39DDB),
      Color(0x55ADD8E6),
      Color(0x33FFB3C6),
    ],
  );

  static const buttonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFB39DDB),
      Color(0xFF87CEEB),
    ],
  );

  static const gameOverlay = Color(0x66000020);
}
