import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// White card: 16px radius, 1px outline-variant border (DESIGN.md "Cards").
class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.containerPadding),
    this.onTap,
    this.color,
    this.border = true,
    this.elevated = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final bool border;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? AppColors.surfaceContainerLowest,
        borderRadius: AppRadius.card,
        border: border ? Border.all(color: AppColors.outlineVariant) : null,
        boxShadow: elevated
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: child,
    );

    if (onTap == null) return card;
    return InkWell(
      borderRadius: AppRadius.card,
      onTap: onTap,
      child: card,
    );
  }
}

/// Reusable "image placeholder" that mirrors the design's hero/photo blocks
/// without depending on remote URLs. Renders a tinted gradient + icon.
class ImagePlaceholder extends StatelessWidget {
  const ImagePlaceholder({
    super.key,
    this.icon = Icons.image_outlined,
    this.colors,
    this.height,
    this.borderRadius,
    this.child,
  });

  final IconData icon;
  final List<Color>? colors;
  final double? height;
  final BorderRadius? borderRadius;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors ??
              [AppColors.primaryContainer, AppColors.primary],
        ),
      ),
      alignment: Alignment.center,
      child: child ??
          Icon(icon, size: 40, color: Colors.white.withValues(alpha: 0.35)),
    );
  }
}
