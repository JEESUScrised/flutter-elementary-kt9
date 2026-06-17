import 'package:elementary/elementary.dart';
import '../domain/entities/note.dart';
import '../domain/usecases/add_note.dart';
import '../domain/usecases/delete_note.dart';
import '../domain/usecases/get_notes.dart';

class NotesModel extends ElementaryModel {
  final GetNotes getNotes;
  final AddNote addNote;
  final DeleteNote deleteNote;

  NotesModel({
    required this.getNotes,
    required this.addNote,
    required this.deleteNote,
  });

  Future<List<Note>> loadNotes() => getNotes();

  Future<void> add(String title) => addNote(title);

  Future<void> remove(String id) => deleteNote(id);
}
