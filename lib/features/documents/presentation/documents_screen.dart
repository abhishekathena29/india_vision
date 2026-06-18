import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/view_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/info_card.dart';
import '../../../core/widgets/search_field.dart';
import '../../../core/widgets/state_views.dart';
import '../data/models/document_models.dart';
import '../providers/documents_provider.dart';
import 'widgets/document_widgets.dart';

/// Essential Documents / Identity Guide ("My Docs" tab).
class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final p = context.read<DocumentsProvider>();
      if (p.state is Idle) p.load();
    });
  }

  void _snack(String msg) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DocumentsProvider>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.containerPadding, 16, AppSpacing.containerPadding, 24),
      children: [
        const _DocumentsHero(),
        const SizedBox(height: 16),
        SearchField(
          hint: 'Search for documents (e.g. Passport, PAN)',
          onChanged: provider.setQuery,
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        StateView<List<IdentityDocument>>(
          state: provider.state,
          emptyMessage: 'No documents match your search.',
          onRetry: provider.load,
          builder: (docs) => Column(
            children: [
              for (final d in docs) ...[
                DocumentCard(
                  document: d,
                  onPrimary: () => _snack('Opening ${d.primaryCta} for ${d.title}'),
                  onSecondary: () => _snack('Opening ${d.secondaryCta}'),
                ),
                const SizedBox(height: 16),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.base),
        ProTipsCard(tips: provider.tips),
        const SizedBox(height: AppSpacing.sectionGap),
        HelplinesCard(
          helplines: provider.helplines,
          onCall: (h) => _snack('Calling ${h.label} (${h.number})…'),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        Text(
          'India Vision Foundation © 2024. All information provided is for '
          'educational purposes based on government guidelines.',
          textAlign: TextAlign.center,
          style: AppTypography.labelSm.copyWith(color: AppColors.outline),
        ),
      ],
    );
  }
}

class _DocumentsHero extends StatelessWidget {
  const _DocumentsHero();

  @override
  Widget build(BuildContext context) {
    return ImagePlaceholder(
      height: 150,
      borderRadius: AppRadius.card,
      colors: const [AppColors.inverseSurface, AppColors.primary],
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.containerPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Identity Guide',
                style: AppTypography.headlineMd.copyWith(color: Colors.white)),
            const SizedBox(height: 8),
            Text('Empowering citizens through knowledge of essential documentation.',
                style: AppTypography.bodyMd
                    .copyWith(color: Colors.white.withValues(alpha: 0.9))),
          ],
        ),
      ),
    );
  }
}
