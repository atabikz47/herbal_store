import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Herbify design tokens. Change colours here and the whole app follows.
class AppColors {
  const AppColors._();

  static const forest = Color(0xFF1E3A2B);
  static const forestSoft = Color(0xFF2E5641);
  static const sage = Color(0xFFDDE8D5);
  static const sageDeep = Color(0xFF8DAA7C);
  static const cream = Color(0xFFF7F4EE);
  static const sand = Color(0xFFEFE8DA);
  static const clay = Color(0xFFC2693E);
  static const claySoft = Color(0xFFF6E3D7);
  static const ink = Color(0xFF1C241F);
  static const muted = Color(0xFF6B746D);
  static const line = Color(0xFFE5E0D5);
  static const danger = Color(0xFFB3261E);
  static const success = Color(0xFF2E7D4F);
  static const warning = Color(0xFFB7791F);
}

class AppSpacing {
  const AppSpacing._();

  static const page = 20.0;
  static const radius = 16.0;
  static const radiusSmall = 10.0;
}

/// Set to false in tests (no network for downloading fonts).
class AppFonts {
  const AppFonts._();

  static bool useGoogleFonts = true;
}

TextStyle displayStyle({
  double size = 28,
  Color color = AppColors.ink,
  FontWeight weight = FontWeight.w600,
  double height = 1.15,
}) {
  final style = TextStyle(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
  );
  return AppFonts.useGoogleFonts
      ? GoogleFonts.playfairDisplay(textStyle: style)
      : style.copyWith(fontFamily: 'serif');
}

ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.forest,
    primary: AppColors.forest,
    onPrimary: Colors.white,
    secondary: AppColors.clay,
    onSecondary: Colors.white,
    surface: Colors.white,
    onSurface: AppColors.ink,
    error: AppColors.danger,
  );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.cream,
  );

  final textTheme = (AppFonts.useGoogleFonts
          ? GoogleFonts.interTextTheme(base.textTheme)
          : base.textTheme)
      .apply(
    bodyColor: AppColors.ink,
    displayColor: AppColors.ink,
  );

  final roundedField = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
    borderSide: const BorderSide(color: AppColors.line),
  );

  return base.copyWith(
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.cream,
      surfaceTintColor: Colors.transparent,
      foregroundColor: AppColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      centerTitle: false,
      titleTextStyle: displayStyle(size: 22),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        side: const BorderSide(color: AppColors.line),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: roundedField,
      enabledBorder: roundedField,
      focusedBorder: roundedField.copyWith(
        borderSide: const BorderSide(color: AppColors.forest, width: 1.4),
      ),
      errorBorder: roundedField.copyWith(
        borderSide: const BorderSide(color: AppColors.danger),
      ),
      focusedErrorBorder: roundedField.copyWith(
        borderSide: const BorderSide(color: AppColors.danger, width: 1.4),
      ),
      labelStyle: const TextStyle(color: AppColors.muted),
      hintStyle: const TextStyle(color: AppColors.muted),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.forest,
        foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.line,
        minimumSize: const Size(48, 52),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.forest,
        minimumSize: const Size(48, 48),
        side: const BorderSide(color: AppColors.line),
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.forest,
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: Colors.white,
      selectedColor: AppColors.forest,
      side: const BorderSide(color: AppColors.line),
      labelStyle: const TextStyle(
        color: AppColors.ink,
        fontWeight: FontWeight.w500,
      ),
      secondaryLabelStyle: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      checkmarkColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      indicatorColor: AppColors.sage,
      height: 68,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontSize: 12,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w600
              : FontWeight.w500,
          color: states.contains(WidgetState.selected)
              ? AppColors.forest
              : AppColors.muted,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? AppColors.forest
              : AppColors.muted,
        ),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.ink,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
      ),
    ),
    dividerTheme: const DividerThemeData(color: AppColors.line, space: 1),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.cream,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
    ),
  );
}
