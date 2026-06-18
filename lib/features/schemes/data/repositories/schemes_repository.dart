import '../models/scheme.dart';
import '../sources/schemes_remote_source.dart';

/// Repository contract for schemes. Providers depend on this abstraction.
abstract interface class SchemesRepository {
  Future<List<Scheme>> list();
  Future<Scheme?> byId(String id);
}

class SchemesRepositoryImpl implements SchemesRepository {
  SchemesRepositoryImpl(this._remote);
  final SchemesRemoteSource _remote;

  List<Scheme>? _cache;

  @override
  Future<List<Scheme>> list() async {
    return _cache ??= await _remote.fetchSchemes();
  }

  @override
  Future<Scheme?> byId(String id) async {
    final all = await list();
    for (final s in all) {
      if (s.id == id) return s;
    }
    return null;
  }
}
