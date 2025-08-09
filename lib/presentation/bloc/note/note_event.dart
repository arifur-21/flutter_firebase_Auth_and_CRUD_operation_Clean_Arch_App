

import 'package:equatable/equatable.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/entities/Notes.dart';

abstract class NoteEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class LoadNotes extends NoteEvent{}

class NoteUpdated extends NoteEvent{
  final List<Notes> notes;
  NoteUpdated(this.notes);

  @override
  List<Object?> get props => [notes];
}

class AddNewNote extends NoteEvent {
  final Notes note;
     AddNewNote(this.note);

  @override
  List<Object> get props => [note];
}

class UpdateExistingNote extends NoteEvent {
  final Notes note;
   UpdateExistingNote(this.note);

  @override
  List<Object> get props => [note];
}

class DeleteExistingNote extends NoteEvent {
  final String id;
  DeleteExistingNote(this.id);

  @override
  List<Object> get props => [id];
}
