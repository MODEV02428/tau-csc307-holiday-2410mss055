import 'package:material_ui/material_ui.dart';

/// Plum & Apricot design tokens for App 2.
class AppTheme {
  static const Color porcelain = Color(0xFFFBF6F2);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color fieldFill = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF2B1B2F);
  static const Color muted = Color(0xFF7C6B7A);
  static const Color plum = Color(0xFF5B2A68);
  static const Color plumDeep = Color(0xFF3D1B4B);
  static const Color plumSoft = Color(0xFFF4E8EE);
  static const Color apricot = Color(0xFFEE8B60);
  static const Color apricotSoft = Color(0xFFFFE6D9);
  static const Color sage = Color(0xFF7DB59A);
  static const Color line = Color(0xFFEADCE2);
  static const Color errorRed = Color(0xFFC43D4B);

  static const double inputRadius = 16;
  static const double cardRadius = 24;

  static const LinearGradient brandGradient = LinearGradient(
    colors: [plumDeep, plum],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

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

  /// Soft-rounded filled field styling. Labels sit above the field in the
  /// screens, so this only handles the box, hint and error text.
  static InputDecoration fieldDecoration(BuildContext context, {String? hint}) {
    final colors = Theme.of(context).colorScheme;
    final baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(inputRadius),
      borderSide: BorderSide(color: colors.outlineVariant, width: 1.5),
    );

    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: colors.surface,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      border: baseBorder,
      enabledBorder: baseBorder,
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(inputRadius)),
        borderSide: BorderSide(color: plum, width: 2),
      ),
      errorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(inputRadius)),
        borderSide: BorderSide(color: errorRed, width: 1.5),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(inputRadius)),
        borderSide: BorderSide(color: errorRed, width: 2),
      ),
      hintStyle: TextStyle(
        color: colors.onSurface.withValues(alpha: 0.38),
        fontWeight: FontWeight.w500,
        fontSize: 15,
      ),
      errorStyle: const TextStyle(
        color: errorRed,
        fontWeight: FontWeight.w700,
        fontSize: 12.5,
        height: 1.25,
      ),
      errorMaxLines: 2,
    );
  }
}
