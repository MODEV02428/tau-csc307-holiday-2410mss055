import 'package:material_ui/material_ui.dart';

/// Plum & Apricot design tokens for App 1.
///
/// Soft rounded cards sit on a warm porcelain page, with deep plum brand
/// surfaces and a warm apricot accent. [light] and [dark] expose the right
/// text, pill and border colours through [ThemeData.colorScheme].
class AppTheme {
  static const Color porcelain = Color(0xFFFBF6F2);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF2B1B2F);
  static const Color plum = Color(0xFF5B2A68);
  static const Color plumDeep = Color(0xFF3D1B4B);
  static const Color plumSoft = Color(0xFFF4E8EE);
  static const Color apricot = Color(0xFFEE8B60);
  static const Color apricotSoft = Color(0xFFFFE6D9);
  static const Color sage = Color(0xFF7DB59A);
  static const Color line = Color(0xFFEADCE2);
  static const Color errorRed = Color(0xFFC43D4B);

  static const Color darkBackground = Color(0xFF1A101C);
  static const Color darkSurface = Color(0xFF241827);
  static const Color darkSurfaceRaised = Color(0xFF2E1F32);
  static const Color darkLine = Color(0xFF3F2C44);
  static const Color darkPlum = Color(0xFFD7A6E5);
  static const Color darkPlumSoft = Color(0xFF3A2141);
  static const Color darkPlumSoftText = Color(0xFFF3D9F8);
  static const Color darkApricot = Color(0xFFFFB38D);
  static const Color darkApricotSoft = Color(0xFF4A2D28);
  static const Color darkApricotSoftText = Color(0xFFFFD9C7);
  static const Color darkInk = Color(0xFFF9EFF4);
  static const Color darkError = Color(0xFFFF8E98);

  static const double cardRadius = 28;
  static const double tileRadius = 18;

  static ThemeData get light {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: plum,
          brightness: Brightness.light,
        ).copyWith(
          primary: plum,
          onPrimary: surface,
          primaryContainer: plumSoft,
          onPrimaryContainer: plumDeep,
          secondary: apricot,
          onSecondary: ink,
          secondaryContainer: apricotSoft,
          onSecondaryContainer: ink,
          surface: surface,
          onSurface: ink,
          outline: plum,
          outlineVariant: line,
          error: errorRed,
          onError: surface,
        );

    return ThemeData(
      fontFamily: 'Archivo',
      colorScheme: scheme,
      scaffoldBackgroundColor: porcelain,
      dividerColor: line,
    );
  }

  static ThemeData get dark {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: plum,
          brightness: Brightness.dark,
        ).copyWith(
          primary: darkPlum,
          onPrimary: darkBackground,
          primaryContainer: darkPlumSoft,
          onPrimaryContainer: darkPlumSoftText,
          secondary: darkApricot,
          onSecondary: darkBackground,
          secondaryContainer: darkApricotSoft,
          onSecondaryContainer: darkApricotSoftText,
          surface: darkSurface,
          onSurface: darkInk,
          outline: darkPlum,
          outlineVariant: darkLine,
          error: darkError,
          onError: darkBackground,
        );

    return ThemeData(
      fontFamily: 'Archivo',
      colorScheme: scheme,
      scaffoldBackgroundColor: darkBackground,
      dividerColor: darkLine,
    );
  }
}
