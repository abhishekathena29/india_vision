import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/buttons.dart';
import '../../../../core/widgets/info_card.dart';
import '../../../../core/widgets/status_chip.dart';
import '../../data/models/course.dart';

/// Standard course card.
class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course, this.onCta});
  final Course course;
  final VoidCallback? onCta;

  @override
  Widget build(BuildContext context) {
    final tag = courseTagColors(course.category);
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CategoryTag(label: course.category.label, bg: tag.bg, fg: tag.fg),
              const Spacer(),
              Icon(
                course.certified
                    ? Icons.verified
                    : course.trending
                        ? Icons.trending_up
                        : Icons.school,
                color: course.certified ? AppColors.secondary : AppColors.primary,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(course.title,
              style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
          const SizedBox(height: 6),
          Text(course.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style:
                  AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _Meta(icon: Icons.schedule, label: course.duration),
              _Meta(icon: Icons.school, label: course.eligibility),
              _Meta(
                  icon: Icons.work,
                  label: course.placementNote,
                  highlight: true),
            ],
          ),
          const SizedBox(height: 16),
          course.cta == CourseCta.viewDetails
              ? GhostButton(label: 'View Course Details', onPressed: onCta)
              : PrimaryButton(
                  label: course.cta == CourseCta.applyNow
                      ? 'Apply Now'
                      : 'Enrollment Interest',
                  onPressed: onCta),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.label, this.highlight = false});
  final IconData icon;
  final String label;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final color =
        highlight ? AppColors.onSecondaryContainer : AppColors.onSurfaceVariant;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(label, style: AppTypography.labelSm.copyWith(color: color)),
      ],
    );
  }
}

/// Wide highlighted card for the recommended Soft Skills program.
class FeaturedCourseCard extends StatelessWidget {
  const FeaturedCourseCard({super.key, required this.course, this.onApply});
  final Course course;
  final VoidCallback? onApply;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      color: AppColors.secondaryFixed,
      border: false,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.surfaceContainerLowest,
                child: const Icon(Icons.record_voice_over,
                    color: AppColors.secondary, size: 32),
              ),
              const SizedBox(width: 16),
              const Expanded(child: StatusChip(kind: StatusKind.recommended)),
            ],
          ),
          const SizedBox(height: 12),
          Text(course.title,
              style: AppTypography.headlineMd
                  .copyWith(color: AppColors.onSecondaryFixed)),
          const SizedBox(height: 8),
          Text(course.description,
              style: AppTypography.bodyMd
                  .copyWith(color: AppColors.onSecondaryFixed)),
          const SizedBox(height: 12),
          Wrap(spacing: 16, runSpacing: 8, children: [
            _Meta(icon: Icons.calendar_today, label: course.batchInfo ?? course.duration),
            _Meta(icon: Icons.group, label: course.placementNote),
          ]),
          const SizedBox(height: 16),
          PrimaryButton(label: 'Apply Now', onPressed: onApply),
        ],
      ),
    );
  }
}
