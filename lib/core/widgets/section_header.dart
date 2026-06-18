import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Section title with an optional trailing action ("View All", "View Calendar").
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
    this.uppercase = false,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool uppercase;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            uppercase ? title.toUpperCase() : title,
            style: uppercase
                ? AppTypography.labelMd.copyWith(
                    color: AppColors.primary,
                    letterSpacing: 1.2,
                  )
                : AppTypography.headlineSm.copyWith(color: AppColors.primary),
          ),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              minimumSize: const Size(0, 36),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  actionLabel!,
                  style: AppTypography.labelMd.copyWith(color: AppColors.secondary),
                ),
                const Icon(Icons.arrow_forward, size: 16, color: AppColors.secondary),
              ],
            ),
          ),
      ],
    );
  }
}
