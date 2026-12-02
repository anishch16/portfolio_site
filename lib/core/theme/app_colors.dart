import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Dark (primary editorial)
  static const darkBg = Color(0xFF0A0B0E);
  static const darkSurface = Color(0xFF12141A);
  static const darkText = Color(0xFFF4F5F7);
  static const darkMuted = Color(0xFF8E939E);

  // Light editorial counterpart
  static const lightBg = Color(0xFFF4F5F7);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightText = Color(0xFF0A0B0E);
  static const lightMuted = Color(0xFF5C616B);

  static const accent = Color(0xFF1877F2);
  static const accentHover = Color(0xFF3B82F6);
  static const hairline = Color(0x1FF4F5F7);
  static const hairlineDark = Color(0x1F0A0B0E);

  static Color bg(Brightness b) =>
      b == Brightness.dark ? darkBg : lightBg;

  static Color surface(Brightness b) =>
      b == Brightness.dark ? darkSurface : lightSurface;

  static Color text(Brightness b) =>
      b == Brightness.dark ? darkText : lightText;

  static Color muted(Brightness b) =>
      b == Brightness.dark ? darkMuted : lightMuted;

  static Color line(Brightness b) =>
      b == Brightness.dark ? hairline : hairlineDark;
}
