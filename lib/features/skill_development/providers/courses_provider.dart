import 'package:flutter/foundation.dart';
import '../../../core/state/view_state.dart';
import '../data/models/course.dart';
import '../data/repositories/training_repository.dart';

/// Drives the Skill Development screen: course list, filters, and the
/// training-centre count for the map card.
class CoursesProvider extends ChangeNotifier {
  CoursesProvider(this._repo);
  final TrainingRepository _repo;

  ViewState<List<Course>> _state = const Idle();
  ViewState<List<Course>> get state => _state;

  List<Course> _all = [];
  CourseFilter _filter = const CourseFilter();
  CourseFilter get filter => _filter;

  int _centerCount = 0;
  int get centerCount => _centerCount;

  Course? get featured =>
      _all.where((c) => c.featured).cast<Course?>().firstWhere((_) => true,
          orElse: () => null);

  List<Course> get _filtered => _all.where((c) {
        if (c.featured) return false; // featured shown separately
        final byCat = _filter.category == null || c.category == _filter.category;
        final byQuery = _filter.query.isEmpty ||
            c.title.toLowerCase().contains(_filter.query) ||
            c.description.toLowerCase().contains(_filter.query);
        return byCat && byQuery;
      }).toList();

  Future<void> load() async {
    _state = const Loading();
    notifyListeners();
    try {
      _all = await _repo.courses();
      _centerCount = (await _repo.centers(_filter.location)).length;
      _emit();
    } catch (e) {
      _state = Failure('Could not load programs. $e');
      notifyListeners();
    }
  }

  void _emit() {
    final filtered = _filtered;
    _state = filtered.isEmpty ? const Empty() : Data(filtered);
    notifyListeners();
  }

  void setQuery(String value) {
    _filter = _filter.copyWith(query: value.trim().toLowerCase());
    _emit();
  }

  void setCategory(CourseCategory? category) {
    _filter = category == null
        ? _filter.copyWith(clearCategory: true)
        : _filter.copyWith(category: category);
    _emit();
  }
}
