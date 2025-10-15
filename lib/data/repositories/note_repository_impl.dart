
import 'package:todo/data/datasources/note_local_data_source.dart';
import 'package:todo/data/models/note.dart';
import 'package:todo/domain/repositories/note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteLocalDataSource localDataSource;

  NoteRepositoryImpl(this.localDataSource);

  @override
  Future<List<Note>> getNotes() async {
    return await localDataSource.getNotes();
  }

  @override
  Future<void> addNote(Note note) async {
    await localDataSource.addNote(note);
  }

  @override
  Future<void> updateNote(Note note) async {
    await localDataSource.updateNote(note);
  }

  @override
  Future<void> deleteNote(dynamic key) async {
    await localDataSource.deleteNote(key);
  }
}
