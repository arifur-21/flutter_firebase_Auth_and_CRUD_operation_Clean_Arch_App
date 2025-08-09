import '../../entities/Notes.dart';
import '../../repository/NoteRepository.dart';


class UpdateNoteUseCase {
  final NoteRepository repo;
  UpdateNoteUseCase(this.repo);

  Future<void> call(Notes note) => repo.updateNote(note);
}
