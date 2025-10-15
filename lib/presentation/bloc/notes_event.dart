
part of 'notes_bloc.dart';

@immutable
abstract class NotesEvent {}

class LoadNotes extends NotesEvent {}

class AddNoteEvent extends NotesEvent {
  final Note note;

  AddNoteEvent(this.note);
}

class UpdateNoteEvent extends NotesEvent {
  final Note note;

  UpdateNoteEvent(this.note);
}

class DeleteNoteEvent extends NotesEvent {
  final dynamic key;

  DeleteNoteEvent(this.key);
}
