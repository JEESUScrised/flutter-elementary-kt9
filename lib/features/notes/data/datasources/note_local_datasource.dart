import '../models/note_model.dart';

class NoteLocalDataSource {
  final List<NoteModel> _notes = [];
  int _id = 1;

  Future<List<NoteModel>> getNotes() async {
    return List.from(_notes);
  }

  Future<void> addNote(String title) async {
    _notes.add(NoteModel(id: '$_id', title: title));
    _id++;
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((n) => n.id == id);
  }
}
