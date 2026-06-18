import 'package:flutter/widgets.dart';

/// 8px linear spacing scale + radii from DESIGN.md.
abstract final class AppSpacing {
  static const double base = 8;
  static const double containerPadding = 16;
  static const double stackGap = 12;
  static const double sectionGap = 24;
  static const double gridGutter = 16;

  /// Minimum touch target (a11y).
  static const double minTouchTarget = 44;
}

/// Corner radii from DESIGN.md "Shapes".
abstract final class AppRadius {
  static const double sm = 4;
  static const double base = 8; // buttons / inputs
  static const double md = 12;
  static const double lg = 16; // large cards
  static const double xl = 24;
  static const double full = 9999;

  static const BorderRadius card = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius button = BorderRadius.all(Radius.circular(base));
  static const BorderRadius pill = BorderRadius.all(Radius.circular(full));
}
