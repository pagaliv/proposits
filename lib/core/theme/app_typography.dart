import 'package:material_ui/material_ui.dart';

abstract final class AppFonts {
  static const String body = 'Manrope';
  static const String display = 'Space Grotesk';
}

abstract final class AppTypography {
  static const TextTheme base = TextTheme(
    displayLarge: TextStyle(
      fontFamily: AppFonts.display,
      fontWeight: FontWeight.w700,
      fontSize: 40,
      height: 1.1,
      letterSpacing: -0.8,
    ),
    displayMedium: TextStyle(
      fontFamily: AppFonts.display,
      fontWeight: FontWeight.w700,
      fontSize: 34,
      height: 1.18,
      letterSpacing: -0.6,
    ),
    displaySmall: TextStyle(
      fontFamily: AppFonts.display,
      fontWeight: FontWeight.w700,
      fontSize: 30,
      height: 1.2,
      letterSpacing: -0.4,
    ),
    headlineLarge: TextStyle(
      fontFamily: AppFonts.display,
      fontWeight: FontWeight.w700,
      fontSize: 28,
      height: 1.22,
      letterSpacing: -0.3,
    ),
    headlineMedium: TextStyle(
      fontFamily: AppFonts.display,
      fontWeight: FontWeight.w600,
      fontSize: 24,
      height: 1.25,
      letterSpacing: -0.2,
    ),
    headlineSmall: TextStyle(
      fontFamily: AppFonts.display,
      fontWeight: FontWeight.w600,
      fontSize: 21,
      height: 1.28,
    ),
    titleLarge: TextStyle(
      fontFamily: AppFonts.body,
      fontWeight: FontWeight.w700,
      fontSize: 19,
      height: 1.3,
      letterSpacing: -0.1,
    ),
    titleMedium: TextStyle(
      fontFamily: AppFonts.body,
      fontWeight: FontWeight.w600,
      fontSize: 16,
      height: 1.38,
    ),
    titleSmall: TextStyle(
      fontFamily: AppFonts.body,
      fontWeight: FontWeight.w600,
      fontSize: 14,
      height: 1.42,
    ),
    bodyLarge: TextStyle(
      fontFamily: AppFonts.body,
      fontWeight: FontWeight.w400,
      fontSize: 16,
      height: 1.5,
    ),
    bodyMedium: TextStyle(
      fontFamily: AppFonts.body,
      fontWeight: FontWeight.w400,
      fontSize: 14,
      height: 1.5,
    ),
    bodySmall: TextStyle(
      fontFamily: AppFonts.body,
      fontWeight: FontWeight.w400,
      fontSize: 12,
      height: 1.42,
    ),
    labelLarge: TextStyle(
      fontFamily: AppFonts.body,
      fontWeight: FontWeight.w600,
      fontSize: 15,
      height: 1.35,
    ),
    labelMedium: TextStyle(
      fontFamily: AppFonts.body,
      fontWeight: FontWeight.w600,
      fontSize: 13,
      height: 1.38,
    ),
    labelSmall: TextStyle(
      fontFamily: AppFonts.body,
      fontWeight: FontWeight.w600,
      fontSize: 12,
      height: 1.34,
      letterSpacing: 0.1,
    ),
  );
}
