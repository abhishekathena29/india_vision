import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/search_field.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../schemes/presentation/scheme_detail_screen.dart';
import '../../schemes/presentation/widgets/scheme_card.dart';
import '../../shell/providers/nav_provider.dart';
import '../providers/home_provider.dart';
import 'widgets/home_sections.dart';

/// Home / Dashboard tab.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _goToTab(BuildContext context, int index) =>
      context.read<NavProvider>().select(index);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.containerPadding, 8, AppSpacing.containerPadding, 24),
      children: [
        HeroSection(
          banner: provider.banner,
          onCta: () => _goToTab(context, 2),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        const SearchField(hint: 'Search schemes, docs, or training...'),
        const SizedBox(height: AppSpacing.sectionGap),
        const SectionHeader(title: 'Quick Access'),
        const SizedBox(height: 12),
        QuickAccessGrid(
          actions: provider.quickActions,
          onTap: (a) => _goToTab(context, a.tabIndex),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        StateView(
          state: provider.liveMeeting,
          builder: (meeting) => meeting == null
              ? const SizedBox.shrink()
              : LiveMeetingCard(
                  meeting: meeting,
                  onJoin: () => _goToTab(context, 2),
                ),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        SectionHeader(
          title: 'Trending Schemes',
          actionLabel: 'View All',
          onAction: () => _goToTab(context, 1),
        ),
        const SizedBox(height: 12),
        StateView(
          state: provider.trending,
          builder: (schemes) => SizedBox(
            height: 290,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: schemes.length,
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (context, i) => TrendingSchemeCard(
                scheme: schemes[i],
                onTap: () => Navigator.of(context)
                    .push(SchemeDetailScreen.route(schemes[i].id)),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        const SectionHeader(title: 'Recent Updates'),
        const SizedBox(height: 12),
        StateView(
          state: provider.updates,
          builder: (items) => Column(
            children: [
              for (final item in items) ...[
                UpdateRow(item: item),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
