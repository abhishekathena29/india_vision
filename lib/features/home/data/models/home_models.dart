import 'package:flutter/material.dart';

/// Hero banner shown at the top of Home.
class HeroBanner {
  const HeroBanner({
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
  });
  final String title;
  final String subtitle;
  final String ctaLabel;
}

/// A Quick Access bento tile.
class QuickAction {
  const QuickAction({
    required this.id,
    required this.label,
    required this.icon,
    required this.tabIndex,
  });
  final String id;
  final String label;
  final IconData icon;

  /// Bottom-nav tab to switch to when tapped.
  final int tabIndex;
}

/// The "Live Meeting - Today" alert card.
class LiveMeetingAlert {
  const LiveMeetingAlert({
    required this.id,
    required this.title,
    required this.minutesUntilStart,
    required this.timeLabel,
  });
  final String id;
  final String title;
  final int minutesUntilStart;
  final String timeLabel;
}

enum UpdateType { application, policy, meeting }

/// A "Recent Updates" feed item.
class UpdateItem {
  const UpdateItem({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.timeAgo,
    this.read = false,
  });
  final String id;
  final UpdateType type;
  final String title;
  final String body;
  final String timeAgo;
  final bool read;

  IconData get icon => switch (type) {
        UpdateType.application => Icons.description,
        UpdateType.policy => Icons.campaign,
        UpdateType.meeting => Icons.event,
      };
}
