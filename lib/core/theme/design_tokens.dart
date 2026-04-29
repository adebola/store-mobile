import 'package:flutter/material.dart';

/// Cold-chain premium palette.
///
/// Light theme is the default; dark theme reuses the same accents on a deep
/// navy ground.
class AppTokens {
  const AppTokens._();

  // --- Brand --------------------------------------------------------------
  static const Color primary = Color(0xFF0B5FFF); // signature cold blue
  static const Color primaryDeep = Color(0xFF061B4E); // deep navy ground
  static const Color accentMint = Color(0xFF5EE6C4); // frost mint, CTA pop
  static const Color accentIce = Color(0xFFB8E3FF); // cool tint, surfaces
  static const Color frost = Color(0xFFE8F2FF); // softest tint

  // --- Semantic -----------------------------------------------------------
  static const Color success = Color(0xFF2ED47E);
  static const Color warning = Color(0xFFFFB264);
  static const Color danger = Color(0xFFE74C3C);
  static const Color info = Color(0xFF00CAE3);

  // --- Surfaces (light) ---------------------------------------------------
  static const Color lightBackground = Color(0xFFF7FAFF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceElevated = Color(0xFFFFFFFF);
  static const Color lightOutline = Color(0xFFE2E8F0);

  // --- Surfaces (dark) ----------------------------------------------------
  static const Color darkBackground = Color(0xFF0A1230);
  static const Color darkSurface = Color(0xFF101A40);
  static const Color darkSurfaceElevated = Color(0xFF18255A);
  static const Color darkOutline = Color(0xFF2C3A6E);

  // --- Text ---------------------------------------------------------------
  static const Color textHigh = Color(0xFF0E1635);
  static const Color textMid = Color(0xFF5A6685);
  static const Color textLow = Color(0xFF8B95B5);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnDark = Color(0xFFE8EEFF);

  // --- Spacing scale ------------------------------------------------------
  static const double space2 = 2;
  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space40 = 40;
  static const double space56 = 56;
  static const double space72 = 72;

  // --- Radii --------------------------------------------------------------
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 18;
  static const double radiusXl = 28;
  static const double radiusPill = 999;

  // --- Elevation / shadow -------------------------------------------------
  static List<BoxShadow> shadowSm = [
    BoxShadow(
      color: primaryDeep.withValues(alpha: 0.06),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> shadowMd = [
    BoxShadow(
      color: primaryDeep.withValues(alpha: 0.10),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> shadowLg = [
    BoxShadow(
      color: primaryDeep.withValues(alpha: 0.14),
      blurRadius: 40,
      offset: const Offset(0, 16),
    ),
  ];

  // --- Gradients (signature look) ----------------------------------------
  static const LinearGradient iceGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0B5FFF), Color(0xFF1FA2FF)],
  );

  static const LinearGradient frostOverlay = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x33B8E3FF), Color(0x00B8E3FF)],
  );

  static const LinearGradient deepNavy = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF061B4E), Color(0xFF0E2D7A)],
  );

  // --- Motion -------------------------------------------------------------
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration medium = Duration(milliseconds: 320);
  static const Duration slow = Duration(milliseconds: 520);
  static const Curve standardEase = Curves.easeOutCubic;
  static const Curve emphasizedEase = Easing.emphasizedDecelerate;
}
