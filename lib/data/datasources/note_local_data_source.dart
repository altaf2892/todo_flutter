
import 'package:hive/hive.dart';
import 'package:todo/data/models/note.dart';

abstract class NoteLocalDataSource {
  Future<List<Note>> getNotes();
  Future<void> addNote(Note note);
  Future<void> updateNote(Note note);
  Future<void> deleteNote(dynamic key);
}

class NoteLocalDataSourceImpl implements NoteLocalDataSource {
  final Box<Note> noteBox;

  NoteLocalDataSourceImpl(this.noteBox);

  @override
  Future<List<Note>> getNotes() async {
    return noteBox.values.toList();
  }

  @override
  Future<void> addNote(Note note) async {
    await noteBox.add(note);
  }

  @override
  Future<void> updateNote(Note note) async {
    await note.save();
  }

  @override
  Future<void> deleteNote(dynamic key) async {
    await noteBox.delete(key);
  }
}
