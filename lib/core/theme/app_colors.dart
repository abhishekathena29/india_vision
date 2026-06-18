import 'package:flutter/material.dart';

/// Color tokens from `stitch_india_vision_app/civic_compass/DESIGN.md`.
///
/// A modernized national palette: Navy (authority), Saffron (action),
/// Green (success), on a soft off-white surface for low eye-strain.
abstract final class AppColors {
  // Surfaces
  static const surface = Color(0xFFF8F9FA);
  static const surfaceDim = Color(0xFFD9DADB);
  static const surfaceBright = Color(0xFFF8F9FA);
  static const surfaceContainerLowest = Color(0xFFFFFFFF);
  static const surfaceContainerLow = Color(0xFFF3F4F5);
  static const surfaceContainer = Color(0xFFEDEEEF);
  static const surfaceContainerHigh = Color(0xFFE7E8E9);
  static const surfaceContainerHighest = Color(0xFFE1E3E4);
  static const surfaceVariant = Color(0xFFE1E3E4);

  // Text / on-surface
  static const onSurface = Color(0xFF191C1D);
  static const onSurfaceVariant = Color(0xFF464653);
  static const inverseSurface = Color(0xFF2E3132);
  static const inverseOnSurface = Color(0xFFF0F1F2);
  static const outline = Color(0xFF767684);
  static const outlineVariant = Color(0xFFC6C5D5);

  // Primary (Navy)
  static const primary = Color(0xFF00003C);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFF000080);
  static const onPrimaryContainer = Color(0xFF777EEA);
  static const primaryFixed = Color(0xFFE0E0FF);
  static const primaryFixedDim = Color(0xFFBFC2FF);
  static const onPrimaryFixed = Color(0xFF00006E);
  static const onPrimaryFixedVariant = Color(0xFF3239A3);
  static const inversePrimary = Color(0xFFBFC2FF);
  static const surfaceTint = Color(0xFF4B53BC);

  // Secondary (Saffron)
  static const secondary = Color(0xFF8F4E00);
  static const onSecondary = Color(0xFFFFFFFF);
  static const secondaryContainer = Color(0xFFFE9832);
  static const onSecondaryContainer = Color(0xFF683700);
  static const secondaryFixed = Color(0xFFFFDCC2);
  static const secondaryFixedDim = Color(0xFFFFB77A);
  static const onSecondaryFixed = Color(0xFF2E1500);
  static const onSecondaryFixedVariant = Color(0xFF6D3A00);

  // Tertiary (Green)
  static const tertiary = Color(0xFF000E04);
  static const onTertiary = Color(0xFFFFFFFF);
  static const tertiaryContainer = Color(0xFF002812);
  static const onTertiaryContainer = Color(0xFF009D59);
  static const tertiaryFixed = Color(0xFF70FDA7);
  static const tertiaryFixedDim = Color(0xFF51DF8E);
  static const onTertiaryFixed = Color(0xFF00210E);
  static const onTertiaryFixedVariant = Color(0xFF00522C);

  // Error
  static const error = Color(0xFFBA1A1A);
  static const onError = Color(0xFFFFFFFF);
  static const errorContainer = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF93000A);

  static const background = Color(0xFFF8F9FA);
  static const onBackground = Color(0xFF191C1D);

  // Status-chip tints (DESIGN.md "Status Indicators")
  static const statusPendingBg = Color(0xFFFFF3D6);
  static const statusPendingFg = Color(0xFF8F4E00);
  static const statusApprovedBg = Color(0xFFD6F5E3);
  static const statusApprovedFg = Color(0xFF00522C);
  static const statusReviewBg = Color(0xFFE0E0FF);
  static const statusReviewFg = Color(0xFF00003C);
  static const statusUrgentBg = Color(0xFFFFE0B2);
  static const statusUrgentFg = Color(0xFF8F4E00);
}
