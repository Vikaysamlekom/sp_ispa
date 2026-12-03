import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Satu sumber kebenaran untuk warna, radius, dan gaya teks.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFFEDF1F8);
  static const Color ink = Color(0xFF111827);
  static const Color secondary = Color(0xFF55607A);
  static const Color accent = Color(0xFF2557D6);
  static const Color white = Color(0xFFFFFFFF);

  /// Kaca: rgba(255,255,255,.60)
  static const Color glass = Color(0x99FFFFFF);

  /// Tepi kaca: rgba(255,255,255,.55)
  static const Color glassBorder = Color(0x8CFFFFFF);

  /// Bayangan: 0 8px 32px rgba(31,41,80,.10)
  static const Color glassShadow = Color(0x1A1F2950);

  /// Tiga lingkaran blur di belakang kaca.
  static const Color orb1 = Color(0xFFA9C4F5);
  static const Color orb2 = Color(0xFFD6E2F8);
  static const Color orb3 = Color(0xFFB4C8EE);
}

class AppRadius {
  AppRadius._();

  static const double card = 28.0;
  static const double cardLarge = 32.0;
  static const double input = 16.0;
  static const double pill = 999.0;
}

class AppElevation {
  AppElevation._();

  static const List<BoxShadow> glass = <BoxShadow>[
    BoxShadow(
      color: AppColors.glassShadow,
      blurRadius: 32,
      spreadRadius: 0,
      offset: Offset(0, 8),
    ),
  ];
}

class AppFilters {
  AppFilters._();

  /// Backdrop blur kaca: sigma 20.
  static ImageFilter get glassBlur => ImageFilter.blur(sigmaX: 20, sigmaY: 20);

  /// Blur lingkaran latar: sigma 70.
  static ImageFilter get orbBlur => ImageFilter.blur(sigmaX: 70, sigmaY: 70);

  /// Saturasi 160% diterapkan pada lapisan latar (di belakang kaca).
  static ColorFilter get saturate160 => ColorFilter.matrix(<double>[
    0.338,
    0.458,
    0.115,
    0,
    0,
    0.171,
    0.829,
    0.115,
    0,
    0,
    0.171,
    0.458,
    0.525,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ]);
}

class AppText {
  AppText._();

  static TextStyle display = GoogleFonts.plusJakartaSans(
    fontSize: 48,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.6,
    height: 1.04,
    color: AppColors.ink,
  );

  static TextStyle headline = GoogleFonts.plusJakartaSans(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.0,
    height: 1.12,
    color: AppColors.ink,
  );

  static TextStyle title = GoogleFonts.plusJakartaSans(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: AppColors.ink,
  );

  static TextStyle body = GoogleFonts.plusJakartaSans(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.secondary,
  );

  static TextStyle bodyStrong = GoogleFonts.plusJakartaSans(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  static TextStyle caption = GoogleFonts.plusJakartaSans(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: AppColors.secondary,
  );

  static TextStyle button = GoogleFonts.plusJakartaSans(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static TextStyle onHero = GoogleFonts.plusJakartaSans(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.8,
    color: AppColors.white,
  );
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      canvasColor: AppColors.background,
      colorScheme: const ColorScheme.light(
        primary: AppColors.accent,
        onPrimary: AppColors.white,
        surface: AppColors.background,
        onSurface: AppColors.ink,
        secondary: AppColors.secondary,
        onSecondary: AppColors.white,
      ),
      fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
      textTheme: TextTheme(
        displayLarge: AppText.display,
        headlineMedium: AppText.headline,
        titleLarge: AppText.title,
        bodyMedium: AppText.body,
        bodySmall: AppText.caption,
        labelLarge: AppText.button,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.ink,
          foregroundColor: AppColors.white,
          textStyle: AppText.button,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: const StadiumBorder(),
          elevation: 0,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.glass,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.glassBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.ink),
        ),
      ),
    );
  }
}
