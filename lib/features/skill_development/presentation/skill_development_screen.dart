import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/view_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/info_card.dart';
import '../../../core/widgets/search_field.dart';
import '../../../core/widgets/state_views.dart';
import '../data/models/course.dart';
import '../providers/courses_provider.dart';
import 'widgets/course_cards.dart';

/// Skill Development / Training Programs screen.
///
/// Reached from Home → "Skill Training" and the More tab. Provides its own
/// scoped [CoursesProvider] unless one is already in scope.
class SkillDevelopmentScreen extends StatefulWidget {
  const SkillDevelopmentScreen({super.key, this.embedded = false});

  /// When true, no AppBar is rendered (used inside the shell's More tab).
  final bool embedded;

  static Route<void> route() => MaterialPageRoute(
        builder: (_) => const SkillDevelopmentScreen(),
      );

  @override
  State<SkillDevelopmentScreen> createState() => _SkillDevelopmentScreenState();
}

class _SkillDevelopmentScreenState extends State<SkillDevelopmentScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final p = context.read<CoursesProvider>();
      if (p.state is Idle) p.load();
    });
  }

  void _snack(String msg) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoursesProvider>();
    final body = ListView(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.containerPadding, 16, AppSpacing.containerPadding, 24),
      children: [
        _Filters(provider: provider),
        const SizedBox(height: AppSpacing.sectionGap),
        _CentersMapCard(count: provider.centerCount, onViewList: () => _snack('Opening centre list…')),
        const SizedBox(height: AppSpacing.sectionGap),
        Text('Available Programs',
            style: AppTypography.headlineMd.copyWith(color: AppColors.primary)),
        const SizedBox(height: 12),
        StateView<List<Course>>(
          state: provider.state,
          emptyMessage: 'No programs match your filters.',
          onRetry: provider.load,
          builder: (courses) => Column(
            children: [
              for (final c in courses) ...[
                CourseCard(course: c, onCta: () => _snack('Interest recorded for ${c.title}')),
                const SizedBox(height: 16),
              ],
            ],
          ),
        ),
        if (provider.featured != null) ...[
          FeaturedCourseCard(
            course: provider.featured!,
            onApply: () => _snack('Applying to ${provider.featured!.title}'),
          ),
          const SizedBox(height: AppSpacing.sectionGap),
        ],
        _CounselingCta(onCallback: () => _snack('Callback requested'), onWhatsApp: () => _snack('Opening WhatsApp…')),
      ],
    );

    if (widget.embedded) return body;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        foregroundColor: AppColors.primary,
        title: Text('Skill Development',
            style:
                AppTypography.headlineSmMobile.copyWith(color: AppColors.primary)),
      ),
      body: body,
    );
  }
}

class _Filters extends StatelessWidget {
  const _Filters({required this.provider});
  final CoursesProvider provider;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Column(
        children: [
          SearchField(
            hint: 'Search courses (IT, Vocational...)',
            onChanged: provider.setQuery,
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                CategoryChip(
                    label: provider.filter.location,
                    selected: true,
                    leadingIcon: Icons.location_on),
                const SizedBox(width: 8),
                for (final c in CourseCategory.values) ...[
                  CategoryChip(
                    label: c.label,
                    selected: provider.filter.category == c,
                    onTap: () => provider.setCategory(
                        provider.filter.category == c ? null : c),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CentersMapCard extends StatelessWidget {
  const _CentersMapCard({required this.count, this.onViewList});
  final int count;
  final VoidCallback? onViewList;

  @override
  Widget build(BuildContext context) {
    return ImagePlaceholder(
      height: 180,
      borderRadius: AppRadius.card,
      colors: const [AppColors.surfaceContainerHigh, AppColors.outlineVariant],
      child: Stack(
        children: [
          const Positioned(
            top: 12,
            right: 12,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.map, color: AppColors.primary),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('$count Training Centers',
                            style: AppTypography.headlineSm
                                .copyWith(color: AppColors.primary)),
                        Text('Available in your current location',
                            style: AppTypography.labelSm),
                      ],
                    ),
                  ),
                  ActionButton(
                      label: 'View List', expand: false, onPressed: onViewList),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CounselingCta extends StatelessWidget {
  const _CounselingCta({this.onCallback, this.onWhatsApp});
  final VoidCallback? onCallback;
  final VoidCallback? onWhatsApp;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      color: AppColors.surfaceContainer,
      child: Column(
        children: [
          Text('Need Career Counseling?',
              style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
          const SizedBox(height: 8),
          Text(
            'Talk to our experts to find the right course for your career path.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          ActionButton(
              label: 'Request Callback', icon: Icons.call, onPressed: onCallback),
          const SizedBox(height: 12),
          GhostButton(
              label: 'WhatsApp Inquiry',
              icon: Icons.chat_bubble_outline,
              onPressed: onWhatsApp),
        ],
      ),
    );
  }
}
