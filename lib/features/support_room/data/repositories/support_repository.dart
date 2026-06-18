import '../models/support_models.dart';
import '../sources/support_remote_source.dart';

abstract interface class SupportRepository {
  bool liveChatActive();
  Future<List<Meeting>> meetings();
  Future<List<TrainingVideo>> videos();
  List<SupportResource> resources();
}

class SupportRepositoryImpl implements SupportRepository {
  SupportRepositoryImpl(this._remote);
  final SupportRemoteSource _remote;

  @override
  bool liveChatActive() => _remote.fetchLiveChatActive();

  @override
  Future<List<Meeting>> meetings() => _remote.fetchMeetings();

  @override
  Future<List<TrainingVideo>> videos() => _remote.fetchVideos();

  @override
  List<SupportResource> resources() => _remote.fetchResources();
}
