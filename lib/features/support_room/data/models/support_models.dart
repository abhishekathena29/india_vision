/// A scheduled or live support / orientation meeting.
class Meeting {
  const Meeting({
    required this.id,
    required this.title,
    required this.host,
    required this.monthLabel,
    required this.dayLabel,
    required this.timeLabel,
    this.isLive = false,
    this.reminderSet = false,
  });
  final String id;
  final String title;
  final String host;
  final String monthLabel; // e.g. "OCT"
  final String dayLabel; // e.g. "24"
  final String timeLabel; // e.g. "02:30 PM • Hosted by Dr. Mehta"
  final bool isLive;
  final bool reminderSet;

  Meeting copyWith({bool? reminderSet}) => Meeting(
        id: id,
        title: title,
        host: host,
        monthLabel: monthLabel,
        dayLabel: dayLabel,
        timeLabel: timeLabel,
        isLive: isLive,
        reminderSet: reminderSet ?? this.reminderSet,
      );
}

/// An orientation / training video.
class TrainingVideo {
  const TrainingVideo({
    required this.id,
    required this.title,
    required this.durationLabel,
    this.featured = false,
  });
  final String id;
  final String title;
  final String durationLabel;
  final bool featured;
}

enum ResourceType { downloadable, link }

/// A downloadable handbook or linked resource.
class SupportResource {
  const SupportResource({
    required this.id,
    required this.title,
    required this.type,
  });
  final String id;
  final String title;
  final ResourceType type;
}
