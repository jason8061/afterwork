import 'package:flutter/material.dart';

import 'app_colors.dart';

/// The Archivo family and the weights the design system uses.
///
/// Registered in `pubspec.yaml` under a single `Archivo` family, so setting
/// [ThemeData.fontFamily] once is enough — individual styles only ever need to
/// pick a weight.
abstract final class AppFonts {
  static const String family = 'Archivo';

  /// Body text, inputs, captions.
  static const FontWeight regular = FontWeight.w400;

  /// Labels, secondary buttons.
  static const FontWeight medium = FontWeight.w500;

  /// Primary buttons, tags, emphasis.
  static const FontWeight bold = FontWeight.w700;

  /// Headings like "WELCOME BACK". Backed by Archivo-Black.
  static const FontWeight black = FontWeight.w800;

  /// A style that names the family explicitly.
  ///
  /// [ThemeData.fontFamily] only reaches the text themes. A `textStyle` handed
  /// to `ButtonStyle`/`styleFrom` *replaces* `labelLarge` rather than merging
  /// with it, so without this the button would quietly fall back to the
  /// platform default font.
  static TextStyle style({
    FontWeight weight = regular,
    double? fontSize,
    double? letterSpacing,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: family,
      fontWeight: weight,
      fontSize: fontSize,
      letterSpacing: letterSpacing,
      color: color,
    );
  }
}

abstract final class AppTheme {
  /// One radius for inputs and buttons alike.
  static const double cornerRadius = 8;

  static ThemeData get light => _build(Brightness.light);

  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final bool isLight = brightness == Brightness.light;

    // Seed from the brand red, then pin the roles the design names outright so
    // they stay exact rather than tonally derived.
    ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.brandRed,
      brightness: brightness,
    ).copyWith(primary: AppColors.brandRed, onPrimary: AppColors.onInk);

    if (isLight) {
      colorScheme = colorScheme.copyWith(
        surface: AppColors.surface,
        onSurface: AppColors.ink,
      );
    }

    return ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      fontFamily: AppFonts.family,
      textTheme: _textTheme,

      // Inputs read as body text on a flat grey fill with near-square corners.
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight ? AppColors.field : colorScheme.surfaceContainerHighest,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: _fieldBorder,
        enabledBorder: _fieldBorder,
        focusedBorder: _fieldBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.brandRed, width: 1.5),
        ),
        labelStyle: const TextStyle(fontWeight: AppFonts.regular),
        hintStyle: const TextStyle(
          fontWeight: AppFonts.regular,
          color: AppColors.hint,
        ),
        helperStyle: const TextStyle(fontWeight: AppFonts.regular),
        errorStyle: const TextStyle(fontWeight: AppFonts.medium),
      ),

      // Primary buttons carry emphasis.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          textStyle: AppFonts.style(weight: AppFonts.bold),
          shape: _buttonShape,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          textStyle: AppFonts.style(weight: AppFonts.bold),
          shape: _buttonShape,
        ),
      ),

      // Secondary buttons sit one step back.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          textStyle: AppFonts.style(weight: AppFonts.medium),
          shape: _buttonShape,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          textStyle: AppFonts.style(weight: AppFonts.medium),
        ),
      ),
    );
  }

  /// Rounded corners, no visible outline — the fill carries the shape.
  static final OutlineInputBorder _fieldBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(cornerRadius),
    borderSide: BorderSide.none,
  );

  static final RoundedRectangleBorder _buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(cornerRadius),
  );

  /// Weight-only overrides — sizes and spacing stay on Material's defaults,
  /// and the family is inherited from [ThemeData.fontFamily].
  static const TextTheme _textTheme = TextTheme(
    // Headings.
    displayLarge: TextStyle(fontWeight: AppFonts.black),
    displayMedium: TextStyle(fontWeight: AppFonts.black),
    displaySmall: TextStyle(fontWeight: AppFonts.black),
    headlineLarge: TextStyle(fontWeight: AppFonts.black),
    headlineMedium: TextStyle(fontWeight: AppFonts.black),
    headlineSmall: TextStyle(fontWeight: AppFonts.black),

    // Emphasis and section titles.
    titleLarge: TextStyle(fontWeight: AppFonts.bold),
    titleMedium: TextStyle(fontWeight: AppFonts.medium),
    titleSmall: TextStyle(fontWeight: AppFonts.medium),

    // Body text and captions.
    bodyLarge: TextStyle(fontWeight: AppFonts.regular),
    bodyMedium: TextStyle(fontWeight: AppFonts.regular),
    bodySmall: TextStyle(fontWeight: AppFonts.regular),

    // Labels. `labelLarge` is what Material buttons pick up by default.
    labelLarge: TextStyle(fontWeight: AppFonts.bold),
    labelMedium: TextStyle(fontWeight: AppFonts.medium),
    labelSmall: TextStyle(fontWeight: AppFonts.medium),
  );
}
