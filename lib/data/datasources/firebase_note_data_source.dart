import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/Notes.dart';

class FirebaseNoteDataSource {

  final collection = FirebaseFirestore.instance.collection('notes');

  Stream<List<Notes>> getNotes() {
    return collection.snapshots().map((snapshot) => snapshot.docs
        .map((doc) => Notes(
      id: doc.id,
      title: doc['title'],
      content: doc['content'],
    ))
        .toList());
  }

  Future<void> addNote(Notes note) async {
    await collection.add({
      'title': note.title,
      'content': note.content,
    });
  }

  Future<void> updateNote(Notes note) async {
    await collection.doc(note.id).update({
      'title': note.title,
      'content': note.content,
    });
  }

  Future<void> deleteNote(String id) async {
    await collection.doc(id).delete();
  }
}
