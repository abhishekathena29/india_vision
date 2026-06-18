import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/info_card.dart';
import '../../../../core/widgets/status_chip.dart';
import '../../data/models/scheme.dart';

/// Category badge color mapping (matches the design's tinted tags).
({Color bg, Color fg}) _tagColors(SchemeCategory c) {
  switch (c.id) {
    case 'education':
      return (bg: AppColors.tertiaryFixed, fg: AppColors.onTertiaryFixedVariant);
    case 'healthcare':
      return (bg: AppColors.secondaryContainer, fg: AppColors.onSecondaryContainer);
    case 'agriculture':
      return (bg: AppColors.primaryFixed, fg: AppColors.onPrimaryFixedVariant);
    case 'social':
      return (bg: AppColors.tertiaryFixedDim, fg: AppColors.onTertiaryFixedVariant);
    default:
      return (bg: AppColors.primaryFixed, fg: AppColors.onPrimaryFixedVariant);
  }
}

/// Full-width scheme card (Schemes list screen).
class SchemeCard extends StatelessWidget {
  const SchemeCard({
    super.key,
    required this.scheme,
    this.onTap,
    this.onBookmark,
  });

  final Scheme scheme;
  final VoidCallback? onTap;
  final VoidCallback? onBookmark;

  @override
  Widget build(BuildContext context) {
    final tag = _tagColors(scheme.category);
    final actionLabel =
        scheme.action == SchemeAction.applyNow ? 'Apply Now' : 'View Details';
    return InfoCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CategoryTag(
                  label: scheme.category.label, bg: tag.bg, fg: tag.fg),
              const Spacer(),
              GestureDetector(
                onTap: onBookmark,
                child: Icon(
                  scheme.bookmarked ? Icons.star : Icons.star_border,
                  size: 20,
                  color:
                      scheme.bookmarked ? AppColors.secondary : AppColors.outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(scheme.title,
              style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(scheme.eligibilityIcon,
                  size: 16, color: AppColors.onSurfaceVariant),
              const SizedBox(width: 4),
              Text(scheme.eligibilityLabel, style: AppTypography.labelMd),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            scheme.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
          ),
          const Divider(height: 24),
          Row(
            children: [
              Text(actionLabel,
                  style: AppTypography.labelMd.copyWith(color: AppColors.secondary)),
              const Spacer(),
              const Icon(Icons.chevron_right, color: AppColors.secondary),
            ],
          ),
        ],
      ),
    );
  }
}

/// Compact card for the Home "Trending Schemes" horizontal carousel.
class TrendingSchemeCard extends StatelessWidget {
  const TrendingSchemeCard({super.key, required this.scheme, this.onTap});

  final Scheme scheme;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: InfoCard(
        padding: EdgeInsets.zero,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: ImagePlaceholder(
                height: 120,
                icon: Icons.image,
                colors: const [AppColors.primaryFixed, AppColors.surfaceContainerHigh],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      StatusChip(
                          kind: scheme.status == SchemeStatus.urgent
                              ? StatusKind.urgent
                              : StatusKind.active),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(scheme.category.label,
                            style: AppTypography.labelSm,
                            overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(scheme.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style:
                          AppTypography.labelMd.copyWith(color: AppColors.primary)),
                  const SizedBox(height: 6),
                  Text(scheme.summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.labelSm),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: onTap,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(40),
                      side: const BorderSide(color: AppColors.primary),
                      foregroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Details'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
