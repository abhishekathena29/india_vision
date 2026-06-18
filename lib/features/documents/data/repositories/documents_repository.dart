import '../models/document_models.dart';
import '../sources/documents_remote_source.dart';

abstract interface class DocumentsRepository {
  Future<List<IdentityDocument>> documents();
  Future<IdentityDocument?> byId(String id);
  List<DocTip> tips();
  List<Helpline> helplines();
}

class DocumentsRepositoryImpl implements DocumentsRepository {
  DocumentsRepositoryImpl(this._remote);
  final DocumentsRemoteSource _remote;

  List<IdentityDocument>? _cache;

  @override
  Future<List<IdentityDocument>> documents() async =>
      _cache ??= await _remote.fetchDocuments();

  @override
  Future<IdentityDocument?> byId(String id) async {
    final all = await documents();
    for (final d in all) {
      if (d.id == id) return d;
    }
    return null;
  }

  @override
  List<DocTip> tips() => _remote.fetchTips();

  @override
  List<Helpline> helplines() => _remote.fetchHelplines();
}
