import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        fontFamily: 'Nunito',
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.softPurple,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColors.deepCosmic,
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontFamily: 'Orbitron',
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: AppColors.whiteGlow,
            letterSpacing: 2,
          ),
          displayMedium: TextStyle(
            fontFamily: 'Orbitron',
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.whiteGlow,
            letterSpacing: 1.5,
          ),
          displaySmall: TextStyle(
            fontFamily: 'Orbitron',
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: AppColors.whiteGlow,
          ),
          headlineMedium: TextStyle(
            fontFamily: 'Nunito',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.whiteGlow,
          ),
          bodyLarge: TextStyle(
            fontFamily: 'Nunito',
            fontSize: 16,
            color: AppColors.whiteGlow,
          ),
          bodyMedium: TextStyle(
            fontFamily: 'Nunito',
            fontSize: 14,
            color: AppColors.whiteGlow,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.softPurple,
            foregroundColor: AppColors.whiteGlow,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            textStyle: const TextStyle(
              fontFamily: 'Nunito',
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.whiteGlow),
      );
}
