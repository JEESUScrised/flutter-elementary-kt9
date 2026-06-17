import 'package:elementary/elementary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../domain/entities/note.dart';
import '../data/datasources/note_local_datasource.dart';
import '../data/repositories/note_repository_impl.dart';
import '../domain/usecases/add_note.dart';
import '../domain/usecases/delete_note.dart';
import '../domain/usecases/get_notes.dart';
import 'notes_model.dart';
import 'notes_page.dart';

abstract interface class INotesWidgetModel implements IWidgetModel {
  ValueListenable<List<Note>> get notes;
  ValueListenable<bool> get loading;
  TextEditingController get inputController;
  void addNote();
  void deleteNote(String id);
}

class NotesWidgetModel extends WidgetModel<NotesPage, NotesModel>
    implements INotesWidgetModel {
  late final ValueNotifier<List<Note>> _notes;
  late final ValueNotifier<bool> _loading;
  late final TextEditingController _inputController;

  NotesWidgetModel(NotesModel model) : super(model);

  @override
  ValueListenable<List<Note>> get notes => _notes;

  @override
  ValueListenable<bool> get loading => _loading;

  @override
  TextEditingController get inputController => _inputController;

  @override
  void initWidgetModel() {
    super.initWidgetModel();
    _notes = ValueNotifier([]);
    _loading = ValueNotifier(false);
    _inputController = TextEditingController();
    _load();
  }

  Future<void> _load() async {
    _loading.value = true;
    _notes.value = await model.loadNotes();
    _loading.value = false;
  }

  @override
  Future<void> addNote() async {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;

    await model.add(text);
    _inputController.clear();
    await _load();
  }

  @override
  Future<void> deleteNote(String id) async {
    await model.remove(id);
    await _load();
  }

  @override
  void dispose() {
    _notes.dispose();
    _loading.dispose();
    _inputController.dispose();
    super.dispose();
  }
}

NotesWidgetModel defaultNotesWidgetModelFactory(BuildContext context) {
  final dataSource = NoteLocalDataSource();
  final repository = NoteRepositoryImpl(dataSource);

  return NotesWidgetModel(
    NotesModel(
      getNotes: GetNotes(repository),
      addNote: AddNote(repository),
      deleteNote: DeleteNote(repository),
    ),
  );
}
