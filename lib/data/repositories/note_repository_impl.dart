import '../../domain/entities/Notes.dart';
import '../../domain/repository/NoteRepository.dart';
import '../datasources/firebase_note_data_source.dart';


class NoteRepositoryImpl implements NoteRepository {
  final FirebaseNoteDataSource dataSource;
  NoteRepositoryImpl(this.dataSource);

  @override
  Stream<List<Notes>> getNotes() => dataSource.getNotes();

  @override
  Future<void> addNote(Notes note) => dataSource.addNote(note);

  @override
  Future<void> updateNote(Notes note) => dataSource.updateNote(note);

  @override
  Future<void> deleteNote(String id) => dataSource.deleteNote(id);
}
