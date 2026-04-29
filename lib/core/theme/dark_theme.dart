import 'package:flutter/material.dart';
import 'package:store_mobile/core/theme/design_tokens.dart';
import 'package:store_mobile/core/theme/light_theme.dart';

ThemeData buildDarkTheme() {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: AppTokens.primary,
    brightness: Brightness.dark,
    primary: AppTokens.primary,
    onPrimary: AppTokens.textOnPrimary,
    secondary: AppTokens.accentMint,
    onSecondary: AppTokens.primaryDeep,
    surface: AppTokens.darkSurface,
    onSurface: AppTokens.textOnDark,
    error: AppTokens.danger,
    outline: AppTokens.darkOutline,
  );

  final textTheme = buildDarkTextTheme();

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: AppTokens.darkBackground,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: AppTokens.darkBackground,
      foregroundColor: AppTokens.textOnDark,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: textTheme.titleLarge,
    ),
    cardTheme: CardThemeData(
      color: AppTokens.darkSurfaceElevated,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusLg),
      ),
      margin: EdgeInsets.zero,
    ),
    inputDecorationTheme: buildDarkInputDecorationTheme(),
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
        foregroundColor: AppTokens.accentMint,
        side: const BorderSide(color: AppTokens.accentMint, width: 1.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppTokens.accentMint),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppTokens.darkSurfaceElevated,
      selectedColor: AppTokens.primary,
      labelStyle: textTheme.labelLarge,
      shape: const StadiumBorder(),
      side: BorderSide.none,
    ),
    dividerTheme: const DividerThemeData(
      color: AppTokens.darkOutline,
      thickness: 1,
      space: 1,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppTokens.darkSurface,
      selectedItemColor: AppTokens.accentMint,
      unselectedItemColor: AppTokens.textLow,
      selectedLabelStyle: textTheme.labelMedium,
      unselectedLabelStyle: textTheme.labelSmall,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppTokens.lightSurface,
      contentTextStyle: textTheme.bodyMedium?.copyWith(
        color: AppTokens.textHigh,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
      ),
      behavior: SnackBarBehavior.floating,
    ),
    splashFactory: InkSparkle.splashFactory,
  );
}
