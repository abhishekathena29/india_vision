import 'package:flutter/foundation.dart';
import '../../../core/state/view_state.dart';
import '../data/models/scheme.dart';
import '../data/repositories/schemes_repository.dart';

/// Drives the Government Schemes list: loading, category filter, search,
/// pagination ("Show More") and bookmarking.
class SchemesListProvider extends ChangeNotifier {
  SchemesListProvider(this._repo);
  final SchemesRepository _repo;

  static const _pageSize = 4;

  ViewState<List<Scheme>> _state = const Idle();
  ViewState<List<Scheme>> get state => _state;

  List<Scheme> _all = [];
  SchemeCategory _selectedCategory = SchemeCategory.all;
  String _query = '';
  int _visible = _pageSize;

  SchemeCategory get selectedCategory => _selectedCategory;
  Scheme? get featured =>
      _all.where((s) => s.featured).cast<Scheme?>().firstWhere((_) => true,
          orElse: () => null);

  List<Scheme> get _filtered {
    return _all.where((s) {
      final byCat = _selectedCategory.id == SchemeCategory.all.id ||
          s.category.id == _selectedCategory.id;
      final byQuery = _query.isEmpty ||
          s.title.toLowerCase().contains(_query) ||
          s.summary.toLowerCase().contains(_query) ||
          s.category.label.toLowerCase().contains(_query);
      return byCat && byQuery;
    }).toList();
  }

  bool get hasMore => _visible < _filtered.length;

  Future<void> load() async {
    _state = const Loading();
    notifyListeners();
    try {
      _all = await _repo.list();
      _emit();
    } catch (e) {
      _state = Failure('Could not load schemes. $e');
      notifyListeners();
    }
  }

  void _emit() {
    final filtered = _filtered;
    if (filtered.isEmpty) {
      _state = const Empty();
    } else {
      _state = Data(filtered.take(_visible).toList());
    }
    notifyListeners();
  }

  void selectCategory(SchemeCategory category) {
    _selectedCategory = category;
    _visible = _pageSize;
    _emit();
  }

  void setQuery(String value) {
    _query = value.trim().toLowerCase();
    _visible = _pageSize;
    _emit();
  }

  void loadMore() {
    _visible += _pageSize;
    _emit();
  }

  void toggleBookmark(String id) {
    _all = [
      for (final s in _all)
        if (s.id == id) s.copyWith(bookmarked: !s.bookmarked) else s,
    ];
    _emit();
  }
}
