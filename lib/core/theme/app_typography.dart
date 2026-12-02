import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static TextStyle display(Color color, {double size = 72}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: size,
        fontWeight: FontWeight.w600,
        height: 1.05,
        letterSpacing: -1.6,
        color: color,
      );

  static TextStyle headline(Color color, {double size = 36}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: size,
        fontWeight: FontWeight.w600,
        height: 1.1,
        letterSpacing: -0.8,
        color: color,
      );

  static TextStyle title(Color color, {double size = 18}) =>
      GoogleFonts.plusJakartaSans(
        fontSize: size,
        fontWeight: FontWeight.w600,
        height: 1.3,
        letterSpacing: -0.2,
        color: color,
      );

  static TextStyle body(Color color, {double size = 16}) =>
      GoogleFonts.plusJakartaSans(
        fontSize: size,
        fontWeight: FontWeight.w400,
        height: 1.7,
        color: color,
      );

  static TextStyle mono(Color color, {double size = 12}) =>
      GoogleFonts.jetBrainsMono(
        fontSize: size,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.6,
        height: 1.4,
        color: color,
      );

  static TextTheme textTheme(Brightness brightness) {
    final on = AppColors.text(brightness);
    final muted = AppColors.muted(brightness);
    return TextTheme(
      displayLarge: display(on, size: 80),
      displayMedium: display(on, size: 56),
      displaySmall: display(on, size: 40),
      headlineMedium: headline(on, size: 32),
      titleLarge: title(on, size: 20),
      titleMedium: title(on, size: 16),
      bodyLarge: body(muted, size: 16),
      bodyMedium: body(muted, size: 14),
      labelLarge: mono(muted, size: 12),
      labelMedium: mono(muted, size: 11),
    );
  }
}
