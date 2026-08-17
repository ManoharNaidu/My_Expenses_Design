import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Heading font: Manrope (weights 500/600/700/800).
TextStyle headFont({
  FontWeight weight = FontWeight.w700,
  double? size,
  Color? color,
}) {
  return GoogleFonts.manrope(fontWeight: weight, fontSize: size, color: color);
}

/// Body font: Source Sans 3 (weights 400/500/600/700).
TextStyle bodyFont({
  FontWeight weight = FontWeight.w400,
  double? size,
  Color? color,
}) {
  return GoogleFonts.sourceSans3(
    fontWeight: weight,
    fontSize: size,
    color: color,
  );
}

ThemeData buildAppTheme(AppColors c) {
  final base = c == AppColors.dark ? Brightness.dark : Brightness.light;
  return ThemeData(
    brightness: base,
    scaffoldBackgroundColor: c.bg,
    primaryColor: c.primary,
    fontFamily: GoogleFonts.sourceSans3().fontFamily,
    colorScheme: ColorScheme(
      brightness: base,
      primary: c.primary,
      onPrimary: Colors.white,
      secondary: c.accent,
      onSecondary: Colors.white,
      error: c.danger,
      onError: Colors.white,
      surface: c.surface,
      onSurface: c.ink,
    ),
    extensions: [c],
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    dividerColor: c.border,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surfaceAlt,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.primary, width: 1.4),
      ),
      hintStyle: bodyFont(color: c.sub, size: 15),
    ),
  );
}
