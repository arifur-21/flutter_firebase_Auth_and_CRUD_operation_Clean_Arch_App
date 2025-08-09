

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/usecases/note/AddNoteUseCase.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/usecases/note/GetNotesUsecase.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/usecases/note/detete_note_use_case.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/usecases/note/update_note_use_case.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/note/note_event.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/note/note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState>{
  final GetNotesUseCase getNotesUseCase;
  final AddNoteUseCase addNoteUseCase;
  final UpdateNoteUseCase updateNoteUseCase;
  final DeleteNoteUseCase deleteNoteUseCase;

  NoteBloc({
      required this.getNotesUseCase,
      required this.addNoteUseCase,
      required this.updateNoteUseCase,
      required this.deleteNoteUseCase})
      : super(NoteInitial()) {

    on<LoadNotes>((event, emit) {
      emit(NoteLoading());
      getNotesUseCase().listen((notes) {
        add(NoteUpdated(notes));
      });
    });

    on<NoteUpdated>((event, emit) {
      emit(NoteLoaded(event.notes));
    });

    on<AddNewNote>((event, emit) async {
      await addNoteUseCase(event.note);
    });

    on<UpdateExistingNote>((event, emit) async {
      print("note update: ${event.note.title}");
      await updateNoteUseCase(event.note);
    });

    on<DeleteExistingNote>((event, emit) async {

      await deleteNoteUseCase(event.id);
    });
  }
}

