import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';

final notesRepositoryProvider = Provider<NotesRepository>((ref) {
  return NotesRepository(ref.watch(appDatabaseProvider));
});

final notesStreamProvider = StreamProvider<List<AppNote>>((ref) {
  return ref.watch(notesRepositoryProvider).watchAllNotes();
});

class NotesRepository {
  NotesRepository(this._db);

  final AppDatabase _db;

  Stream<List<AppNote>> watchAllNotes() {
    return (_db.select(_db.appNotes)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<int> addNote({required String title, String content = ''}) {
    return _db.into(_db.appNotes).insert(
          AppNotesCompanion.insert(
            title: title,
            content: Value(content),
          ),
        );
  }

  Future<int> deleteNote(int id) {
    return (_db.delete(_db.appNotes)..where((t) => t.id.equals(id))).go();
  }
}
