import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/info_card.dart';
import '../../skill_development/presentation/skill_development_screen.dart';
import '../providers/nav_provider.dart';

/// "More" tab — secondary entry points (Skill Development, Scholarships, etc.).
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final entries = <_MoreEntry>[
      _MoreEntry(
        icon: Icons.construction,
        title: 'Skill Development',
        subtitle: 'Training programs & centres',
        onTap: () => Navigator.of(context).push(SkillDevelopmentScreen.route()),
      ),
      _MoreEntry(
        icon: Icons.school,
        title: 'Scholarships',
        subtitle: 'Education grants & criteria',
        onTap: () => context.read<NavProvider>().select(1),
      ),
      const _MoreEntry(
        icon: Icons.volunteer_activism,
        title: 'Donate',
        subtitle: 'Support our rehabilitation work',
      ),
      const _MoreEntry(
        icon: Icons.info_outline,
        title: 'About India Vision',
        subtitle: 'Our mission & impact',
      ),
      const _MoreEntry(
        icon: Icons.settings,
        title: 'Settings',
        subtitle: 'Language, notifications, account',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.containerPadding, 16, AppSpacing.containerPadding, 24),
      children: [
        Text('More',
            style: AppTypography.headlineMd.copyWith(color: AppColors.primary)),
        const SizedBox(height: 16),
        for (final e in entries) ...[
          InfoCard(
            onTap: e.onTap,
            child: Row(children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.primaryFixed.withValues(alpha: 0.4),
                child: Icon(e.icon, color: AppColors.primary),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(e.title, style: AppTypography.labelMd),
                    Text(e.subtitle,
                        style: AppTypography.labelSm
                            .copyWith(color: AppColors.onSurfaceVariant)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant),
            ]),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _MoreEntry {
  const _MoreEntry({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
}
