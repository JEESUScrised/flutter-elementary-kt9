import '../entities/note.dart';

abstract class NoteRepository {
  Future<List<Note>> getNotes();
  Future<void> addNote(String title);
  Future<void> deleteNote(String id);
}
