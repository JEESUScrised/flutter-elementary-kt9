import '../../domain/entities/note.dart';

class NoteModel {
  final String id;
  final String title;

  NoteModel({required this.id, required this.title});

  Note toEntity() => Note(id: id, title: title);
}
