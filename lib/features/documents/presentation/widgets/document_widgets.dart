import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/buttons.dart';
import '../../../../core/widgets/info_card.dart';
import '../../../../core/widgets/status_chip.dart';
import '../../data/models/document_models.dart';

StatusKind _statusKind(DocStatus s) => switch (s) {
      DocStatus.availableOnline => StatusKind.availableOnline,
      DocStatus.reviewNeeded => StatusKind.reviewNeeded,
      DocStatus.electionSpecial => StatusKind.electionSpecial,
      DocStatus.familyDoc => StatusKind.familyDoc,
    };

IconData _secondaryIcon(DocSecondaryType t) => switch (t) {
      DocSecondaryType.checklist => Icons.checklist,
      DocSecondaryType.findBooth => Icons.location_on,
      DocSecondaryType.eligibility => Icons.help_outline,
      DocSecondaryType.steps => Icons.list_alt,
    };

/// A document card with primary (apply) and secondary (checklist) actions.
class DocumentCard extends StatelessWidget {
  const DocumentCard({
    super.key,
    required this.document,
    this.onPrimary,
    this.onSecondary,
  });
  final IdentityDocument document;
  final VoidCallback? onPrimary;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    // PAN uses the saffron CTA in the design; others use navy.
    final usesActionCta = document.status == DocStatus.reviewNeeded;
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.surfaceContainerHigh,
                child: Icon(document.icon, color: AppColors.primary),
              ),
              const Spacer(),
              StatusChip(kind: _statusKind(document.status)),
            ],
          ),
          const SizedBox(height: 12),
          Text(document.title,
              style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
          const SizedBox(height: 6),
          Text(document.description,
              style:
                  AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 16),
          usesActionCta
              ? ActionButton(label: document.primaryCta, onPressed: onPrimary)
              : PrimaryButton(label: document.primaryCta, onPressed: onPrimary),
          const SizedBox(height: 12),
          GhostButton(
            label: document.secondaryCta,
            icon: _secondaryIcon(document.secondaryType),
            onPressed: onSecondary,
          ),
        ],
      ),
    );
  }
}

/// "Pro Tips for Document Safety" card.
class ProTipsCard extends StatelessWidget {
  const ProTipsCard({super.key, required this.tips});
  final List<DocTip> tips;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      color: AppColors.surfaceContainer,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.lightbulb, color: AppColors.secondary),
            const SizedBox(width: 8),
            Text('Pro Tips for Document Safety',
                style:
                    AppTypography.labelMd.copyWith(color: AppColors.primary)),
          ]),
          const SizedBox(height: 12),
          for (final tip in tips)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(tip.icon, size: 20, color: AppColors.onSurfaceVariant),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tip.title, style: AppTypography.labelMd),
                      Text(tip.body,
                          style: AppTypography.labelSm
                              .copyWith(color: AppColors.onSurfaceVariant)),
                    ],
                  ),
                ),
              ]),
            ),
        ],
      ),
    );
  }
}

/// National helplines card with tappable rows.
class HelplinesCard extends StatelessWidget {
  const HelplinesCard({super.key, required this.helplines, this.onCall});
  final List<Helpline> helplines;
  final ValueChanged<Helpline>? onCall;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      color: AppColors.surfaceContainer,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('National Helplines',
              style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
          const SizedBox(height: 12),
          for (final h in helplines) ...[
            InfoCard(
              onTap: () => onCall?.call(h),
              padding: const EdgeInsets.all(12),
              child: Row(children: [
                const Icon(Icons.call, color: AppColors.primary, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(h.label, style: AppTypography.labelSm),
                      Text(h.number,
                          style: AppTypography.headlineSm
                              .copyWith(color: AppColors.primary)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant),
              ]),
            ),
            const SizedBox(height: AppSpacing.base),
          ],
        ],
      ),
    );
  }
}
