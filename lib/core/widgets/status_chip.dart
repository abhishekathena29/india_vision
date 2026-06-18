import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

/// Semantic status of a pill badge (DESIGN.md "Status Indicators").
enum StatusKind {
  active,
  urgent,
  pending,
  approved,
  review,
  availableOnline,
  reviewNeeded,
  electionSpecial,
  familyDoc,
  trending,
  recommended,
}

/// Pill-shaped tinted badge used across cards.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.kind, this.labelOverride, this.icon});

  final StatusKind kind;
  final String? labelOverride;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, label) = _style(kind);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: AppRadius.pill),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            (labelOverride ?? label).toUpperCase(),
            style: AppTypography.badge.copyWith(color: fg),
          ),
        ],
      ),
    );
  }

  (Color, Color, String) _style(StatusKind kind) {
    switch (kind) {
      case StatusKind.active:
      case StatusKind.approved:
      case StatusKind.availableOnline:
        return (
          AppColors.statusApprovedBg,
          AppColors.statusApprovedFg,
          kind == StatusKind.availableOnline ? 'Available Online' : 'Active',
        );
      case StatusKind.urgent:
      case StatusKind.pending:
        return (AppColors.statusPendingBg, AppColors.statusPendingFg,
            kind == StatusKind.urgent ? 'Urgent' : 'Pending');
      case StatusKind.reviewNeeded:
        return (AppColors.statusUrgentBg, AppColors.statusUrgentFg, 'Review Needed');
      case StatusKind.review:
      case StatusKind.electionSpecial:
        return (AppColors.statusReviewBg, AppColors.statusReviewFg,
            kind == StatusKind.electionSpecial ? 'Election Special' : 'Review');
      case StatusKind.familyDoc:
        return (AppColors.statusApprovedBg, AppColors.statusApprovedFg, 'Family Doc');
      case StatusKind.trending:
        return (AppColors.secondaryContainer, AppColors.onSecondaryContainer, 'Trending');
      case StatusKind.recommended:
        return (AppColors.secondaryFixed, AppColors.onSecondaryFixedVariant,
            'Highly Recommended');
    }
  }
}

/// Small rectangular category tag used on scheme / course cards.
class CategoryTag extends StatelessWidget {
  const CategoryTag({super.key, required this.label, this.bg, this.fg});

  final String label;
  final Color? bg;
  final Color? fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg ?? AppColors.primaryFixed,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTypography.badge.copyWith(color: fg ?? AppColors.onPrimaryFixedVariant),
      ),
    );
  }
}
