import '../models/course.dart';
import '../sources/training_remote_source.dart';

abstract interface class TrainingRepository {
  Future<List<Course>> courses();
  Future<List<TrainingCenter>> centers(String region);
}

class TrainingRepositoryImpl implements TrainingRepository {
  TrainingRepositoryImpl(this._remote);
  final TrainingRemoteSource _remote;

  List<Course>? _coursesCache;

  @override
  Future<List<Course>> courses() async =>
      _coursesCache ??= await _remote.fetchCourses();

  @override
  Future<List<TrainingCenter>> centers(String region) async {
    final all = await _remote.fetchCenters();
    return all.where((c) => c.region == region).toList();
  }
}
