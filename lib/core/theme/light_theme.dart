import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store_mobile/core/theme/design_tokens.dart';

ThemeData buildLightTheme() {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: AppTokens.primary,
    primary: AppTokens.primary,
    onPrimary: AppTokens.textOnPrimary,
    secondary: AppTokens.accentMint,
    onSecondary: AppTokens.primaryDeep,
    surface: AppTokens.lightSurface,
    onSurface: AppTokens.textHigh,
    error: AppTokens.danger,
    outline: AppTokens.lightOutline,
  );

  final textTheme = _buildTextTheme(AppTokens.textHigh, AppTokens.textMid);

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: AppTokens.lightBackground,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: AppTokens.lightBackground,
      foregroundColor: AppTokens.textHigh,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: textTheme.titleLarge,
      systemOverlayStyle: null,
    ),
    cardTheme: CardThemeData(
      color: AppTokens.lightSurface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusLg),
      ),
      margin: EdgeInsets.zero,
    ),
    inputDecorationTheme: _inputDecorationTheme(
      fillColor: AppTokens.lightSurface,
      borderColor: AppTokens.lightOutline,
      focusedColor: AppTokens.primary,
      hintColor: AppTokens.textLow,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(56),
        backgroundColor: AppTokens.primary,
        foregroundColor: AppTokens.textOnPrimary,
        textStyle: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(56),
        foregroundColor: AppTokens.primary,
        side: const BorderSide(color: AppTokens.primary, width: 1.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppTokens.primary),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppTokens.frost,
      selectedColor: AppTokens.primary,
      labelStyle: textTheme.labelLarge,
      shape: const StadiumBorder(),
      side: BorderSide.none,
    ),
    dividerTheme: const DividerThemeData(
      color: AppTokens.lightOutline,
      thickness: 1,
      space: 1,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppTokens.lightSurface,
      selectedItemColor: AppTokens.primary,
      unselectedItemColor: AppTokens.textLow,
      selectedLabelStyle: textTheme.labelMedium,
      unselectedLabelStyle: textTheme.labelSmall,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppTokens.primaryDeep,
      contentTextStyle: textTheme.bodyMedium?.copyWith(
        color: AppTokens.textOnDark,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
      ),
      behavior: SnackBarBehavior.floating,
    ),
    splashFactory: InkSparkle.splashFactory,
  );
}

TextTheme _buildTextTheme(Color highColor, Color midColor) {
  final outfit = GoogleFonts.outfitTextTheme();
  final inter = GoogleFonts.interTextTheme();
  return TextTheme(
    displayLarge: outfit.displayLarge?.copyWith(
      color: highColor,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
    ),
    displayMedium: outfit.displayMedium?.copyWith(
      color: highColor,
      fontWeight: FontWeight.w700,
    ),
    displaySmall: outfit.displaySmall?.copyWith(
      color: highColor,
      fontWeight: FontWeight.w700,
    ),
    headlineLarge: outfit.headlineLarge?.copyWith(
      color: highColor,
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: outfit.headlineMedium?.copyWith(
      color: highColor,
      fontWeight: FontWeight.w600,
    ),
    headlineSmall: outfit.headlineSmall?.copyWith(
      color: highColor,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: outfit.titleLarge?.copyWith(
      color: highColor,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: outfit.titleMedium?.copyWith(
      color: highColor,
      fontWeight: FontWeight.w600,
    ),
    titleSmall: outfit.titleSmall?.copyWith(
      color: highColor,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: inter.bodyLarge?.copyWith(color: highColor),
    bodyMedium: inter.bodyMedium?.copyWith(color: highColor),
    bodySmall: inter.bodySmall?.copyWith(color: midColor),
    labelLarge: inter.labelLarge?.copyWith(
      color: highColor,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: inter.labelMedium?.copyWith(color: midColor),
    labelSmall: inter.labelSmall?.copyWith(color: midColor),
  );
}

InputDecorationTheme _inputDecorationTheme({
  required Color fillColor,
  required Color borderColor,
  required Color focusedColor,
  required Color hintColor,
}) {
  OutlineInputBorder border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        borderSide: BorderSide(color: color, width: width),
      );

  return InputDecorationTheme(
    filled: true,
    fillColor: fillColor,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppTokens.space16,
      vertical: AppTokens.space20,
    ),
    hintStyle: TextStyle(color: hintColor),
    border: border(borderColor),
    enabledBorder: border(borderColor),
    focusedBorder: border(focusedColor, 1.6),
    errorBorder: border(AppTokens.danger),
    focusedErrorBorder: border(AppTokens.danger, 1.6),
  );
}

InputDecorationTheme buildDarkInputDecorationTheme() => _inputDecorationTheme(
      fillColor: AppTokens.darkSurfaceElevated,
      borderColor: AppTokens.darkOutline,
      focusedColor: AppTokens.accentMint,
      hintColor: AppTokens.textLow,
    );

TextTheme buildDarkTextTheme() =>
    _buildTextTheme(AppTokens.textOnDark, AppTokens.textLow);
