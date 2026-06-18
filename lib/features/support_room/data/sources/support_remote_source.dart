import '../models/support_models.dart';

/// Mock source for the Virtual Support Room.
class SupportRemoteSource {
  bool fetchLiveChatActive() => true;

  Future<List<Meeting>> fetchMeetings() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const [
      Meeting(
        id: 'm1',
        title: 'Weekly Group Wellness',
        host: 'Dr. Mehta',
        monthLabel: 'OCT',
        dayLabel: '24',
        timeLabel: '02:30 PM • Hosted by Dr. Mehta',
        isLive: true,
      ),
      Meeting(
        id: 'm2',
        title: 'Skill Development Intro',
        host: 'Orientation Hall B',
        monthLabel: 'OCT',
        dayLabel: '26',
        timeLabel: '10:00 AM • Orientation Hall B',
      ),
    ];
  }

  Future<List<TrainingVideo>> fetchVideos() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return const [
      TrainingVideo(
          id: 'v1',
          title: 'IVF Journey: Getting Started',
          durationLabel: '12:45 • Essential Guide',
          featured: true),
      TrainingVideo(id: 'v2', title: 'Skill Building 101', durationLabel: '08:20'),
      TrainingVideo(id: 'v3', title: 'Success Stories', durationLabel: '15:10'),
    ];
  }

  List<SupportResource> fetchResources() => const [
        SupportResource(
            id: 'r1',
            title: 'Orientation Handbook',
            type: ResourceType.downloadable),
        SupportResource(
            id: 'r2', title: 'Room Guidelines & FAQs', type: ResourceType.link),
      ];
}
