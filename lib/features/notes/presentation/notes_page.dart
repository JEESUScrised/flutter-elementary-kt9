import 'package:elementary/elementary.dart';
import 'package:flutter/material.dart';
import '../domain/entities/note.dart';
import 'notes_widget_model.dart';

class NotesPage extends ElementaryWidget<NotesWidgetModel> {
  const NotesPage({
    super.key,
    WidgetModelFactory wmFactory = defaultNotesWidgetModelFactory,
  }) : super(wmFactory);

  @override
  Widget build(INotesWidgetModel wm) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MVVM + Elementary'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: wm.inputController,
                    decoration: const InputDecoration(
                      hintText: 'Новая заметка',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: wm.addNote,
                  child: const Text('Добавить'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ValueListenableBuilder<bool>(
              valueListenable: wm.loading,
              builder: (_, isLoading, __) {
                if (isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return ValueListenableBuilder<List<Note>>(
                  valueListenable: wm.notes,
                  builder: (_, notes, __) {
                    if (notes.isEmpty) {
                      return const Center(child: Text('Заметок нет'));
                    }

                    return ListView.builder(
                      itemCount: notes.length,
                      itemBuilder: (context, index) {
                        final note = notes[index];
                        return ListTile(
                          title: Text(note.title),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => wm.deleteNote(note.id),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
