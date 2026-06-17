import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/note_local_datasource.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteLocalDataSource dataSource;

  NoteRepositoryImpl(this.dataSource);

  @override
  Future<List<Note>> getNotes() async {
    final notes = await dataSource.getNotes();
    return notes.map((n) => n.toEntity()).toList();
  }

  @override
  Future<void> addNote(String title) {
    return dataSource.addNote(title);
  }

  @override
  Future<void> deleteNote(String id) {
    return dataSource.deleteNote(id);
  }
}
