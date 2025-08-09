import '../../entities/Notes.dart';
import '../../repository/NoteRepository.dart';

class GetNotesUseCase {
  final NoteRepository repo;
  GetNotesUseCase(this.repo);

  Stream<List<Notes>> call() => repo.getNotes();
}