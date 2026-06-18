import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/view_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../data/models/support_models.dart';
import '../providers/support_room_provider.dart';
import 'widgets/support_widgets.dart';

/// Virtual Support Room ("Meetings" tab).
class SupportRoomScreen extends StatefulWidget {
  const SupportRoomScreen({super.key});

  @override
  State<SupportRoomScreen> createState() => _SupportRoomScreenState();
}

class _SupportRoomScreenState extends State<SupportRoomScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final p = context.read<SupportRoomProvider>();
      if (p.meetings is Idle) p.load();
    });
  }

  void _snack(String msg) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SupportRoomProvider>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.containerPadding, 16, AppSpacing.containerPadding, 24),
      children: [
        LiveStatusHeader(
          liveChatActive: provider.liveChatActive,
          onRequestCounselling: () => _snack('Counselling request submitted'),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        const SectionHeader(
            title: 'Upcoming Meetings',
            uppercase: true,
            actionLabel: 'View Calendar'),
        const SizedBox(height: 12),
        StateView<List<Meeting>>(
          state: provider.meetings,
          onRetry: provider.load,
          builder: (meetings) => Column(
            children: [
              for (final m in meetings) ...[
                MeetingCard(
                  meeting: m,
                  onJoin: () => _snack('Joining ${m.title}…'),
                  onReminder: () => provider.toggleReminder(m.id),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        const SectionHeader(title: 'Orientation & Training', uppercase: true),
        const SizedBox(height: 12),
        StateView<List<TrainingVideo>>(
          state: provider.videos,
          builder: (videos) => VideoLibraryGrid(
            videos: videos,
            onTap: (v) => _snack('Playing ${v.title}…'),
            onBrowse: () => _snack('Opening video library…'),
          ),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        const SectionHeader(title: 'Available Resources', uppercase: true),
        const SizedBox(height: 12),
        for (final r in provider.resources) ...[
          ResourceRow(resource: r, onTap: () => _snack('Opening ${r.title}…')),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

/// Live status header with the saffron "Request Counselling" CTA.
class LiveStatusHeader extends StatelessWidget {
  const LiveStatusHeader({
    super.key,
    required this.liveChatActive,
    this.onRequestCounselling,
  });
  final bool liveChatActive;
  final VoidCallback? onRequestCounselling;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text('Virtual Support Room',
                  style: AppTypography.headlineMd
                      .copyWith(color: AppColors.primary)),
            ),
            if (liveChatActive)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.tertiaryFixed,
                  borderRadius: AppRadius.pill,
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const CircleAvatar(
                      radius: 4, backgroundColor: AppColors.onTertiaryFixedVariant),
                  const SizedBox(width: 6),
                  Text('Live Chat Active',
                      style: AppTypography.labelSm
                          .copyWith(color: AppColors.onTertiaryFixedVariant)),
                ]),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Connect with counselors, attend orientation meetings, and access '
          'training resources for your rehabilitation journey.',
          style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        ActionButton(
          label: 'Request Counselling',
          icon: Icons.support_agent,
          onPressed: onRequestCounselling,
        ),
      ],
    );
  }
}
