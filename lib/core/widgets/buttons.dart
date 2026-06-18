import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

/// Navy filled button — high-emphasis structural action.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.expand = true,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return _BaseButton(
      label: label,
      icon: icon,
      onPressed: onPressed,
      expand: expand,
      background: AppColors.primary,
      foreground: AppColors.onPrimary,
    );
  }
}

/// Saffron filled button — primary CTA ("Apply Now", "Request Counselling").
class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.expand = true,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return _BaseButton(
      label: label,
      icon: icon,
      onPressed: onPressed,
      expand: expand,
      background: AppColors.secondary,
      foreground: AppColors.onSecondary,
    );
  }
}

/// Navy-outline transparent button — secondary actions.
class GhostButton extends StatelessWidget {
  const GhostButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.expand = true,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return _BaseButton(
      label: label,
      icon: icon,
      onPressed: onPressed,
      expand: expand,
      background: Colors.transparent,
      foreground: AppColors.primary,
      border: const BorderSide(color: AppColors.primary),
    );
  }
}

class _BaseButton extends StatelessWidget {
  const _BaseButton({
    required this.label,
    required this.background,
    required this.foreground,
    this.icon,
    this.onPressed,
    this.expand = true,
    this.border,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool expand;
  final Color background;
  final Color foreground;
  final BorderSide? border;

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 20, color: foreground),
          const SizedBox(width: AppSpacing.base),
        ],
        Flexible(
          child: Text(
            label,
            style: AppTypography.labelMd.copyWith(color: foreground),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );

    return Material(
      color: background,
      borderRadius: AppRadius.button,
      child: InkWell(
        borderRadius: AppRadius.button,
        onTap: onPressed,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: AppRadius.button,
            border: border != null ? Border.fromBorderSide(border!) : null,
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}
