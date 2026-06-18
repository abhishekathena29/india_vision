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
import '../../../core/widgets/status_chip.dart';
import '../data/models/scheme.dart';
import '../providers/schemes_list_provider.dart';
import 'scheme_detail_screen.dart';
import 'widgets/scheme_card.dart';

/// Government Schemes tab.
class SchemesScreen extends StatefulWidget {
  const SchemesScreen({super.key});

  @override
  State<SchemesScreen> createState() => _SchemesScreenState();
}

class _SchemesScreenState extends State<SchemesScreen> {
  @override
  void initState() {
    super.initState();
    // Defer to after first frame: load() notifies synchronously and all tabs
    // mount together inside the shell's IndexedStack.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<SchemesListProvider>();
      if (provider.state is Idle) provider.load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SchemesListProvider>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.containerPadding, 16, AppSpacing.containerPadding, 24),
      children: [
        Text('Government Schemes',
            style: AppTypography.headlineMd.copyWith(color: AppColors.primary)),
        const SizedBox(height: 8),
        Text(
          'Empowering citizens through transparent access to welfare '
          'initiatives and developmental programs.',
          style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        SearchField(
          hint: 'Search by name, benefit or category...',
          onChanged: provider.setQuery,
          trailing: const Icon(Icons.tune, color: AppColors.primary),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        _CategoryBar(provider: provider),
        const SizedBox(height: AppSpacing.sectionGap),
        if (provider.featured != null) ...[
          _FeaturedBanner(
            scheme: provider.featured!,
            onTap: () => Navigator.of(context)
                .push(SchemeDetailScreen.route(provider.featured!.id)),
          ),
          const SizedBox(height: AppSpacing.sectionGap),
        ],
        StateView<List<Scheme>>(
          state: provider.state,
          emptyMessage: 'No schemes match your filters.',
          onRetry: provider.load,
          builder: (schemes) => Column(
            children: [
              for (final scheme in schemes) ...[
                SchemeCard(
                  scheme: scheme,
                  onBookmark: () => provider.toggleBookmark(scheme.id),
                  onTap: () => Navigator.of(context)
                      .push(SchemeDetailScreen.route(scheme.id)),
                ),
                const SizedBox(height: 16),
              ],
              if (provider.hasMore)
                GhostButton(
                  label: 'Show More Schemes',
                  icon: Icons.expand_more,
                  expand: false,
                  onPressed: provider.loadMore,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CategoryBar extends StatelessWidget {
  const _CategoryBar({required this.provider});
  final SchemesListProvider provider;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: SchemeCategory.filterBar.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final cat = SchemeCategory.filterBar[i];
          return CategoryChip(
            label: cat.label,
            selected: provider.selectedCategory.id == cat.id,
            onTap: () => provider.selectCategory(cat),
          );
        },
      ),
    );
  }
}

class _FeaturedBanner extends StatelessWidget {
  const _FeaturedBanner({required this.scheme, this.onTap});
  final Scheme scheme;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ImagePlaceholder(
        height: 180,
        borderRadius: AppRadius.card,
        colors: const [AppColors.primaryContainer, AppColors.primary],
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StatusChip(kind: StatusKind.trending),
              const SizedBox(height: 8),
              Text(scheme.title,
                  style: AppTypography.headlineSm.copyWith(color: Colors.white)),
              const SizedBox(height: 4),
              Text(scheme.summary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyMd
                      .copyWith(color: Colors.white.withValues(alpha: 0.85))),
            ],
          ),
        ),
      ),
    );
  }
}
