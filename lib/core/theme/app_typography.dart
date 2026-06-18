import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Typography scale from DESIGN.md.
///
/// Inter for structure/headlines; Atkinson Hyperlegible Next for functional
/// labels/micro-copy (low-vision accessibility). The font files are not bundled,
/// so [_inter] / [_label] fall back to the platform default while preserving the
/// size / weight / spacing hierarchy. To use the real faces, add the fonts to
/// pubspec.yaml and set the family names here.
abstract final class AppTypography {
  static const String _inter = 'Inter';
  static const String _label = 'Atkinson Hyperlegible Next';

  static const headlineLg = TextStyle(
    fontFamily: _inter,
    fontSize: 32,
    height: 40 / 32,
    letterSpacing: -0.64,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
  );

  static const headlineMd = TextStyle(
    fontFamily: _inter,
    fontSize: 24,
    height: 32 / 24,
    letterSpacing: -0.24,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
  );

  static const headlineSm = TextStyle(
    fontFamily: _inter,
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
  );

  static const headlineSmMobile = TextStyle(
    fontFamily: _inter,
    fontSize: 18,
    height: 24 / 18,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
  );

  static const bodyLg = TextStyle(
    fontFamily: _inter,
    fontSize: 18,
    height: 28 / 18,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurface,
  );

  static const bodyMd = TextStyle(
    fontFamily: _inter,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurface,
  );

  static const labelMd = TextStyle(
    fontFamily: _label,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0.14,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
  );

  static const labelSm = TextStyle(
    fontFamily: _label,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w500,
    color: AppColors.onSurfaceVariant,
  );

  /// Tiny uppercase badge text (e.g. "ACTIVE", "URGENT").
  static const badge = TextStyle(
    fontFamily: _label,
    fontSize: 10,
    height: 14 / 10,
    letterSpacing: 0.5,
    fontWeight: FontWeight.w700,
  );
}
