import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/info_card.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/status_chip.dart';
import '../data/models/scheme.dart';
import '../data/repositories/schemes_repository.dart';
import '../providers/scheme_detail_provider.dart';

/// Scheme detail route. Created with its own scoped provider.
class SchemeDetailScreen extends StatelessWidget {
  const SchemeDetailScreen({super.key, required this.schemeId});
  final String schemeId;

  static Route<void> route(String schemeId) => MaterialPageRoute(
        builder: (_) => SchemeDetailScreen(schemeId: schemeId),
      );

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (c) =>
          SchemeDetailProvider(c.read<SchemesRepository>(), schemeId)..load(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.surface,
          surfaceTintColor: Colors.transparent,
          foregroundColor: AppColors.primary,
          title: Text('Scheme Details',
              style: AppTypography.headlineSmMobile
                  .copyWith(color: AppColors.primary)),
        ),
        body: Consumer<SchemeDetailProvider>(
          builder: (context, provider, _) => StateView(
            state: provider.state,
            onRetry: provider.load,
            builder: (scheme) => _Body(scheme: scheme),
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.scheme});
  final Scheme scheme;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      children: [
        ImagePlaceholder(
          height: 160,
          borderRadius: AppRadius.card,
          child: const Icon(Icons.account_balance, size: 56, color: Colors.white24),
        ),
        const SizedBox(height: 16),
        Row(children: [
          StatusChip(
              kind: scheme.status == SchemeStatus.urgent
                  ? StatusKind.urgent
                  : StatusKind.active),
          const SizedBox(width: 8),
          Text(scheme.category.label, style: AppTypography.labelSm),
        ]),
        const SizedBox(height: 8),
        Text(scheme.title,
            style: AppTypography.headlineMd.copyWith(color: AppColors.primary)),
        const SizedBox(height: 12),
        Text(scheme.description, style: AppTypography.bodyMd),
        const SizedBox(height: 24),
        _Eligibility(scheme: scheme),
        if (scheme.benefits.isNotEmpty)
          _BulletSection(title: 'Benefits', items: scheme.benefits),
        if (scheme.documentsRequired.isNotEmpty)
          _BulletSection(
              title: 'Documents Required', items: scheme.documentsRequired),
        if (scheme.steps.isNotEmpty)
          _BulletSection(title: 'How to Apply', items: scheme.steps),
        const SizedBox(height: 24),
        ActionButton(
          label: scheme.action == SchemeAction.applyNow ? 'Apply Now' : 'Learn More',
          icon: Icons.open_in_new,
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Opening official application…')),
          ),
        ),
      ],
    );
  }
}

class _Eligibility extends StatelessWidget {
  const _Eligibility({required this.scheme});
  final Scheme scheme;
  @override
  Widget build(BuildContext context) {
    return InfoCard(
      color: AppColors.surfaceContainerLow,
      border: false,
      child: Row(children: [
        Icon(scheme.eligibilityIcon, color: AppColors.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Eligibility', style: AppTypography.labelSm),
            Text(scheme.eligibilityLabel, style: AppTypography.labelMd),
          ]),
        ),
      ]),
    );
  }
}

class _BulletSection extends StatelessWidget {
  const _BulletSection({required this.title, required this.items});
  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title,
            style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
        const SizedBox(height: 8),
        for (final item in items)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.check_circle,
                  size: 18, color: AppColors.onTertiaryContainer),
              const SizedBox(width: 8),
              Expanded(child: Text(item, style: AppTypography.bodyMd)),
            ]),
          ),
      ]),
    );
  }
}
