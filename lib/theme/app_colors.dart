import 'package:flutter/material.dart';

/// Centralized color palette for the app.
///
/// Keeping colors in one place makes it trivial to re-skin the whole
/// app (e.g. for dark mode or white-labeling) without touching widgets.
///
/// Palette derived from the Excelerate logo gradient:
/// orange-red -> coral/red -> magenta/pink.
class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFFE8562B); // Logo orange-red (dot grid / start of gradient)
  static const Color primaryDark = Color(0xFFC7441F); // Deeper burnt orange, for pressed states
  static const Color primaryLight = Color(0xFFF0805A); // Lighter coral tint
  static const Color secondary = Color(0xFFD6127C); // Logo magenta/pink (end of gradient)

  // Gradient used on hero / button surfaces — mirrors the logo's
  // horizontal orange -> red -> pink sweep.
  static const List<Color> primaryGradient = [
    Color(0xFFE8562B), // orange-red
    Color(0xFFE0392F), // red midpoint
    Color(0xFFD6127C), // magenta/pink
  ];

  /// Primary button color.
  static const Color primaryButtonColor = Color(0xFFE8562B); // matches brand primary

  // Neutrals
  static const Color background = Color(0xFFF8F7F9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF3EFF1);

  static const Color textPrimary = Color(0xFF1B1F2A); // matches logo's dark navy/charcoal
  static const Color textSecondary = Color(0xFF6B6F7B);
  static const Color textHint = Color(0xFF9DA0AB);

  static const Color border = Color(0xFFE7E3E6);
  static const Color divider = Color(0xFFECE8EA);

  // Semantic
  static const Color success = Color(0xFF16A34A);
  static const Color error = Color(0xFFDC2626);
  static const Color warning = Color(0xFFF59E0B);

  // Shadows
  static Color shadowColor = const Color(0xFF1B1F2A).withValues(alpha: 0.06);
  static Color primaryShadow = const Color(0xFFE8562B).withValues(alpha: 0.25);

  // AppColors for Samantha's screens. #Alhaji.
  static const Color navyBlue = Color(0xFF0D1B3E);
  static const Color excelOrange = Color(0xFFF7941D);
  static const Color ratePink = Color(0xFFEC1E79);
  static const Color skyBlue = Color(0xFF2196F3);
}

