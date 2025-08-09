import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_in/auth_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/auth_page/sign_in_page.dart';
import '../../../core/di/service_locator.dart';
import '../../../domain/entities/Notes.dart';
import '../../bloc/note/note_bloc.dart';
import '../../bloc/note/note_event.dart';
import '../../bloc/note/note_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/service_locator.dart';
import '../../../domain/entities/Notes.dart';
import '../../bloc/note/note_bloc.dart';
import '../../bloc/note/note_event.dart';
import '../../bloc/note/note_state.dart';

class NotePage extends StatelessWidget {
  const NotePage({super.key});

  @override
  Widget build(BuildContext context) {
    // BlocProvider দেয়ার দরকার নেই, উপরের MultiBlocProvider থেকে এসে Bloc গুলো পাওয়া যাবে

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('My Notes', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25))),
        backgroundColor: Colors.teal,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'logout') {
                context.read<AuthBloc>().add(SignOUt());
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              }
            },
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem(value: 'settings', child: Text('Settings')),
                const PopupMenuItem(value: 'logout', child: Text('Logout')),
              ];
            },
          ),
        ],
      ),
      body: BlocBuilder<NoteBloc, NoteState>(
        builder: (context, state) {
          if (state is NoteLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NoteLoaded) {
            return ListView.builder(
              itemCount: state.notes.length,
              itemBuilder: (context, index) {
                final note = state.notes[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                  child: Card(
                    elevation: 12,
                    color: Colors.teal,
                    child: ListTile(
                      title: Text(note.title, style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold)),
                      subtitle: Text(note.content, style: const TextStyle(fontSize: 16, color: Colors.white)),
                      onTap: () => showNoteDialog(context, note: note),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, size: 30, color: Colors.red),
                        onPressed: () => context.read<NoteBloc>().add(DeleteExistingNote(note.id)),
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => showNoteDialog(context),
      ),
    );
  }

  void showNoteDialog(BuildContext context, {Notes? note}) {
    final isEdit = note != null;
    final titleController = TextEditingController(text: isEdit ? note.title : '');
    final contentController = TextEditingController(text: isEdit ? note.content : '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(isEdit ? 'Update Note' : 'Add Note'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
            TextField(controller: contentController, decoration: const InputDecoration(labelText: 'Content')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              final noteToSave = Notes(
                id: isEdit ? note.id : '',
                title: titleController.text.trim(),
                content: contentController.text.trim(),
              );

              if (isEdit) {
                context.read<NoteBloc>().add(UpdateExistingNote(noteToSave));
              } else {
                context.read<NoteBloc>().add(AddNewNote(noteToSave));
              }

              Navigator.pop(context);
            },
            child: Text(isEdit ? 'Update' : 'Add'),
          ),
        ],
      ),
    );
  }
}


