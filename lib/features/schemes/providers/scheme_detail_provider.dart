import 'package:flutter/foundation.dart';
import '../../../core/state/view_state.dart';
import '../data/models/scheme.dart';
import '../data/repositories/schemes_repository.dart';

/// Scoped to a single scheme detail route.
class SchemeDetailProvider extends ChangeNotifier {
  SchemeDetailProvider(this._repo, this.schemeId);
  final SchemesRepository _repo;
  final String schemeId;

  ViewState<Scheme> _state = const Idle();
  ViewState<Scheme> get state => _state;

  Future<void> load() async {
    _state = const Loading();
    notifyListeners();
    try {
      final scheme = await _repo.byId(schemeId);
      _state = scheme == null ? const Empty() : Data(scheme);
    } catch (e) {
      _state = Failure('Could not load this scheme. $e');
    }
    notifyListeners();
  }
}
