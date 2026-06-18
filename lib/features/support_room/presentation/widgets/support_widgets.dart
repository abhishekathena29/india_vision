import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/buttons.dart';
import '../../../../core/widgets/info_card.dart';
import '../../data/models/support_models.dart';

/// Meeting card with a date chip and Join / Set Reminder action.
class MeetingCard extends StatelessWidget {
  const MeetingCard({
    super.key,
    required this.meeting,
    this.onJoin,
    this.onReminder,
  });
  final Meeting meeting;
  final VoidCallback? onJoin;
  final VoidCallback? onReminder;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(meeting.monthLabel, style: AppTypography.labelSm),
                Text(meeting.dayLabel,
                    style: AppTypography.headlineSm
                        .copyWith(color: AppColors.primary)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meeting.title,
                    style: AppTypography.labelMd
                        .copyWith(color: AppColors.primary)),
                Text(meeting.timeLabel, style: AppTypography.labelSm),
                const SizedBox(height: 12),
                meeting.isLive
                    ? PrimaryButton(
                        label: 'Join Now',
                        icon: Icons.videocam,
                        expand: false,
                        onPressed: onJoin)
                    : GhostButton(
                        label: meeting.reminderSet
                            ? 'Reminder Set'
                            : 'Set Reminder',
                        icon: meeting.reminderSet
                            ? Icons.notifications_active
                            : Icons.notifications_none,
                        expand: false,
                        onPressed: onReminder),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Bento video grid: 1 large + 2 square thumbnails + browse button.
class VideoLibraryGrid extends StatelessWidget {
  const VideoLibraryGrid({
    super.key,
    required this.videos,
    this.onTap,
    this.onBrowse,
  });
  final List<TrainingVideo> videos;
  final ValueChanged<TrainingVideo>? onTap;
  final VoidCallback? onBrowse;

  @override
  Widget build(BuildContext context) {
    final featured = videos.where((v) => v.featured).toList();
    final rest = videos.where((v) => !v.featured).take(2).toList();
    return Column(
      children: [
        if (featured.isNotEmpty)
          _VideoTile(video: featured.first, height: 180, onTap: onTap),
        if (rest.isNotEmpty) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              for (var i = 0; i < rest.length; i++) ...[
                Expanded(
                    child: _VideoTile(
                        video: rest[i], height: 120, onTap: onTap)),
                if (i == 0 && rest.length > 1) const SizedBox(width: 12),
              ],
            ],
          ),
        ],
        const SizedBox(height: 16),
        GhostButton(label: 'Browse Video Library', onPressed: onBrowse),
      ],
    );
  }
}

class _VideoTile extends StatelessWidget {
  const _VideoTile({required this.video, required this.height, this.onTap});
  final TrainingVideo video;
  final double height;
  final ValueChanged<TrainingVideo>? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap?.call(video),
      child: ImagePlaceholder(
        height: height,
        borderRadius: AppRadius.card,
        colors: const [AppColors.inverseSurface, AppColors.onSurface],
        child: Stack(
          children: [
            const Center(
              child: Icon(Icons.play_circle_fill, color: Colors.white70, size: 44),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(video.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style:
                            AppTypography.labelMd.copyWith(color: Colors.white)),
                    if (video.durationLabel.isNotEmpty)
                      Text(video.durationLabel,
                          style: AppTypography.labelSm
                              .copyWith(color: Colors.white70)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A downloadable / linked support resource row.
class ResourceRow extends StatelessWidget {
  const ResourceRow({super.key, required this.resource, this.onTap});
  final SupportResource resource;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            resource.type == ResourceType.downloadable
                ? Icons.menu_book
                : Icons.contact_support,
            color: AppColors.secondary,
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(resource.title, style: AppTypography.bodyMd)),
          Icon(
            resource.type == ResourceType.downloadable
                ? Icons.download
                : Icons.chevron_right,
            color: AppColors.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
