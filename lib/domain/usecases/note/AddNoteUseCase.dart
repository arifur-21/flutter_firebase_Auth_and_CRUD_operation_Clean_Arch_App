
import '../../entities/Notes.dart';
import '../../repository/NoteRepository.dart';

class AddNoteUseCase{
  final NoteRepository repo;
  AddNoteUseCase(this.repo);

  Future<void> call (Notes note){
    print("add note : $note");
    return repo.addNote(note);
  }
}