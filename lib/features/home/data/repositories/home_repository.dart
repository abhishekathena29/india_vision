import '../models/home_models.dart';
import '../sources/home_remote_source.dart';

abstract interface class HomeRepository {
  HeroBanner banner();
  List<QuickAction> quickActions();
  Future<LiveMeetingAlert?> liveMeeting();
  Future<List<UpdateItem>> updates();
}

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._remote);
  final HomeRemoteSource _remote;

  @override
  HeroBanner banner() => _remote.fetchBanner();

  @override
  List<QuickAction> quickActions() => _remote.fetchQuickActions();

  @override
  Future<LiveMeetingAlert?> liveMeeting() => _remote.fetchLiveMeeting();

  @override
  Future<List<UpdateItem>> updates() => _remote.fetchUpdates();
}
