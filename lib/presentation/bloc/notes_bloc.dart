
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:todo/data/models/note.dart';
import 'package:todo/domain/usecases/note_usecases.dart';

part 'notes_event.dart';
part 'notes_state.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  final GetNotes getNotes;
  final AddNote addNote;
  final UpdateNote updateNote;
  final DeleteNote deleteNote;

  NotesBloc({
    required this.getNotes,
    required this.addNote,
    required this.updateNote,
    required this.deleteNote,
  }) : super(NotesInitial()) {
    on<LoadNotes>((event, emit) async {
      emit(NotesLoading());
      try {
        final notes = await getNotes();
        emit(NotesLoaded(notes));
      } catch (e) {
        emit(NotesError(e.toString()));
      }
    });

    on<AddNoteEvent>((event, emit) async {
      try {
        await addNote(event.note);
        add(LoadNotes());
      } catch (e) {
        emit(NotesError(e.toString()));
      }
    });

    on<UpdateNoteEvent>((event, emit) async {
      try {
        await updateNote(event.note);
        add(LoadNotes());
      } catch (e) {
        emit(NotesError(e.toString()));
      }
    });

    on<DeleteNoteEvent>((event, emit) async {
      try {
        await deleteNote(event.key);
        add(LoadNotes());
      } catch (e) {
        emit(NotesError(e.toString()));
      }
    });
  }
}
