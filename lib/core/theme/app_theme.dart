import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

ThemeData buildDarkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.darkBg,
    colorScheme: const ColorScheme.dark(
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkText,
      primary: AppColors.accent,
      onPrimary: Colors.white,
      secondary: AppColors.accentHover,
    ),
    textTheme: AppTypography.textTheme(Brightness.dark),
    dividerColor: AppColors.hairline,
  );
}

ThemeData buildLightTheme() {
  return ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.lightBg,
    colorScheme: const ColorScheme.light(
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightText,
      primary: AppColors.accent,
      onPrimary: Colors.white,
      secondary: AppColors.accentHover,
    ),
    textTheme: AppTypography.textTheme(Brightness.light),
    dividerColor: AppColors.hairlineDark,
  );
}
