import '../../repository/NoteRepository.dart';


class DeleteNoteUseCase {
  final NoteRepository repo;
  DeleteNoteUseCase(this.repo);

  Future<void> call(String id) => repo.deleteNote(id);
}
