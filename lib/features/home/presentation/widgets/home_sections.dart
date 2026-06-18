import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/info_card.dart';
import '../../data/models/home_models.dart';

/// Hero banner with the saffron "Support Room" CTA.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.banner, this.onCta});
  final HeroBanner banner;
  final VoidCallback? onCta;

  @override
  Widget build(BuildContext context) {
    return ImagePlaceholder(
      borderRadius: AppRadius.card,
      colors: const [AppColors.primaryContainer, AppColors.primary],
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.containerPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(banner.title,
                style: AppTypography.headlineMd.copyWith(color: Colors.white)),
            const SizedBox(height: 8),
            Text(banner.subtitle,
                style: AppTypography.bodyMd
                    .copyWith(color: Colors.white.withValues(alpha: 0.9))),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.icon(
                onPressed: onCta,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: AppColors.onSecondary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                icon: const Icon(Icons.video_chat, size: 20),
                label: Text(banner.ctaLabel, style: AppTypography.labelMd
                    .copyWith(color: AppColors.onSecondary)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 2x2 Quick Access bento grid.
class QuickAccessGrid extends StatelessWidget {
  const QuickAccessGrid({super.key, required this.actions, this.onTap});
  final List<QuickAction> actions;
  final ValueChanged<QuickAction>? onTap;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.7,
      children: [
        for (final a in actions)
          InfoCard(
            onTap: () => onTap?.call(a),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.primaryFixed.withValues(alpha: 0.4),
                  child: Icon(a.icon, color: AppColors.primary),
                ),
                const SizedBox(height: 8),
                Text(a.label,
                    style: AppTypography.labelMd, textAlign: TextAlign.center),
              ],
            ),
          ),
      ],
    );
  }
}

/// Navy "Live Meeting - Today" alert.
class LiveMeetingCard extends StatelessWidget {
  const LiveMeetingCard({super.key, required this.meeting, this.onJoin});
  final LiveMeetingAlert meeting;
  final VoidCallback? onJoin;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: AppRadius.card,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.event, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Live Meeting - Today',
                    style: AppTypography.labelSm
                        .copyWith(color: AppColors.secondaryFixed)),
                Text(meeting.title,
                    style: AppTypography.labelMd.copyWith(color: Colors.white)),
                Text('Starts in ${meeting.minutesUntilStart} mins • ${meeting.timeLabel}',
                    style: AppTypography.labelSm
                        .copyWith(color: Colors.white.withValues(alpha: 0.8))),
              ],
            ),
          ),
          FilledButton(
            onPressed: onJoin,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
              shape: const StadiumBorder(),
            ),
            child: const Text('Join'),
          ),
        ],
      ),
    );
  }
}

/// A single "Recent Updates" row.
class UpdateRow extends StatelessWidget {
  const UpdateRow({super.key, required this.item});
  final UpdateItem item;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      color: AppColors.surfaceContainerLow,
      border: false,
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.secondary.withValues(alpha: 0.1),
            child: Icon(item.icon, color: AppColors.secondary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(item.title, style: AppTypography.labelMd),
                    ),
                    Text(item.timeAgo,
                        style: AppTypography.labelSm
                            .copyWith(color: AppColors.outline)),
                  ],
                ),
                const SizedBox(height: 2),
                Text(item.body,
                    style: AppTypography.labelSm
                        .copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
