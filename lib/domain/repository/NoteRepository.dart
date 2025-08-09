import '../entities/Notes.dart';

abstract class NoteRepository {
  Stream<List<Notes>> getNotes();
  Future<void> addNote(Notes note);
  Future<void> updateNote(Notes note);
  Future<void> deleteNote(String id);
}
