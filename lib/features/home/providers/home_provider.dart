import 'package:flutter/foundation.dart';
import '../../../core/state/view_state.dart';
import '../../schemes/data/models/scheme.dart';
import '../../schemes/data/repositories/schemes_repository.dart';
import '../data/models/home_models.dart';
import '../data/repositories/home_repository.dart';

/// Aggregates the Home dashboard sections: hero, quick actions, live meeting,
/// trending schemes and recent updates.
class HomeProvider extends ChangeNotifier {
  HomeProvider(this._home, this._schemes);
  final HomeRepository _home;
  final SchemesRepository _schemes;

  late HeroBanner banner = _home.banner();
  late List<QuickAction> quickActions = _home.quickActions();

  ViewState<LiveMeetingAlert?> _liveMeeting = const Idle();
  ViewState<LiveMeetingAlert?> get liveMeeting => _liveMeeting;

  ViewState<List<Scheme>> _trending = const Idle();
  ViewState<List<Scheme>> get trending => _trending;

  ViewState<List<UpdateItem>> _updates = const Idle();
  ViewState<List<UpdateItem>> get updates => _updates;

  Future<void> load() async {
    _liveMeeting = const Loading();
    _trending = const Loading();
    _updates = const Loading();
    notifyListeners();

    await Future.wait([_loadLiveMeeting(), _loadTrending(), _loadUpdates()]);
  }

  Future<void> _loadLiveMeeting() async {
    try {
      _liveMeeting = Data(await _home.liveMeeting());
    } catch (e) {
      _liveMeeting = Failure('$e');
    }
    notifyListeners();
  }

  Future<void> _loadTrending() async {
    try {
      final all = await _schemes.list();
      _trending = all.isEmpty ? const Empty() : Data(all.take(4).toList());
    } catch (e) {
      _trending = Failure('Could not load schemes. $e');
    }
    notifyListeners();
  }

  Future<void> _loadUpdates() async {
    try {
      final items = await _home.updates();
      _updates = items.isEmpty ? const Empty() : Data(items);
    } catch (e) {
      _updates = Failure('$e');
    }
    notifyListeners();
  }
}
