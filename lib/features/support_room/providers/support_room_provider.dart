import 'package:flutter/foundation.dart';
import '../../../core/state/view_state.dart';
import '../data/models/support_models.dart';
import '../data/repositories/support_repository.dart';

/// Drives the Virtual Support Room: live status, meetings, videos, resources.
class SupportRoomProvider extends ChangeNotifier {
  SupportRoomProvider(this._repo);
  final SupportRepository _repo;

  late bool liveChatActive = _repo.liveChatActive();
  late List<SupportResource> resources = _repo.resources();

  ViewState<List<Meeting>> _meetings = const Idle();
  ViewState<List<Meeting>> get meetings => _meetings;

  ViewState<List<TrainingVideo>> _videos = const Idle();
  ViewState<List<TrainingVideo>> get videos => _videos;

  Future<void> load() async {
    _meetings = const Loading();
    _videos = const Loading();
    notifyListeners();
    await Future.wait([_loadMeetings(), _loadVideos()]);
  }

  Future<void> _loadMeetings() async {
    try {
      final list = await _repo.meetings();
      _meetings = list.isEmpty ? const Empty() : Data(list);
    } catch (e) {
      _meetings = Failure('Could not load meetings. $e');
    }
    notifyListeners();
  }

  Future<void> _loadVideos() async {
    try {
      final list = await _repo.videos();
      _videos = list.isEmpty ? const Empty() : Data(list);
    } catch (e) {
      _videos = Failure('Could not load videos. $e');
    }
    notifyListeners();
  }

  void toggleReminder(String meetingId) {
    final current = _meetings;
    if (current is! Data<List<Meeting>>) return;
    _meetings = Data([
      for (final m in current.value)
        if (m.id == meetingId) m.copyWith(reminderSet: !m.reminderSet) else m,
    ]);
    notifyListeners();
  }
}
