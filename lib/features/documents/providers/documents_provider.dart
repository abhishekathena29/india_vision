import 'package:flutter/foundation.dart';
import '../../../core/state/view_state.dart';
import '../data/models/document_models.dart';
import '../data/repositories/documents_repository.dart';

/// Drives the Identity Guide: searchable document list, safety tips, helplines.
class DocumentsProvider extends ChangeNotifier {
  DocumentsProvider(this._repo);
  final DocumentsRepository _repo;

  late List<DocTip> tips = _repo.tips();
  late List<Helpline> helplines = _repo.helplines();

  ViewState<List<IdentityDocument>> _state = const Idle();
  ViewState<List<IdentityDocument>> get state => _state;

  List<IdentityDocument> _all = [];
  String _query = '';

  List<IdentityDocument> get _filtered => _all
      .where((d) =>
          _query.isEmpty ||
          d.title.toLowerCase().contains(_query) ||
          d.description.toLowerCase().contains(_query))
      .toList();

  Future<void> load() async {
    _state = const Loading();
    notifyListeners();
    try {
      _all = await _repo.documents();
      _emit();
    } catch (e) {
      _state = Failure('Could not load documents. $e');
      notifyListeners();
    }
  }

  void _emit() {
    final filtered = _filtered;
    _state = filtered.isEmpty ? const Empty() : Data(filtered);
    notifyListeners();
  }

  void setQuery(String value) {
    _query = value.trim().toLowerCase();
    _emit();
  }
}
