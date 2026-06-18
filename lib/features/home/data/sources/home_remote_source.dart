import 'package:flutter/material.dart';
import '../models/home_models.dart';

/// Mock source for the Home dashboard.
class HomeRemoteSource {
  HeroBanner fetchBanner() => const HeroBanner(
        title: 'Empowering Change',
        subtitle:
            'India Vision Foundation is committed to social reform through '
            'rehabilitation and education.',
        ctaLabel: 'Support Room',
      );

  List<QuickAction> fetchQuickActions() => const [
        QuickAction(
            id: 'schemes',
            label: 'Govt Schemes',
            icon: Icons.account_balance,
            tabIndex: 1),
        QuickAction(
            id: 'scholarships',
            label: 'Scholarships',
            icon: Icons.school,
            tabIndex: 1),
        QuickAction(
            id: 'skill',
            label: 'Skill Training',
            icon: Icons.construction,
            tabIndex: 4),
        QuickAction(
            id: 'docs',
            label: 'Essential Docs',
            icon: Icons.folder_shared,
            tabIndex: 3),
      ];

  Future<LiveMeetingAlert?> fetchLiveMeeting() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return const LiveMeetingAlert(
      id: 'reentry-workshop',
      title: 'Skill Re-entry Workshop',
      minutesUntilStart: 45,
      timeLabel: '2:30 PM',
    );
  }

  Future<List<UpdateItem>> fetchUpdates() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return const [
      UpdateItem(
        id: 'u1',
        type: UpdateType.application,
        title: 'Application Approved',
        body:
            'Your request for PMKVY enrollment has been successfully processed.',
        timeAgo: '2h ago',
      ),
      UpdateItem(
        id: 'u2',
        type: UpdateType.policy,
        title: 'New Scholarship Policy',
        body: 'Read about the updated criteria for higher education grants.',
        timeAgo: 'Yesterday',
      ),
    ];
  }
}
