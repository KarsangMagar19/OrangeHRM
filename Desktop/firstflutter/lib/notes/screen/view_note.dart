import 'package:firstflutter/auth/user_model.dart';
import 'package:firstflutter/auth/user_provider.dart';
import 'package:firstflutter/notes/screen/add_note.dart';
import 'package:firstflutter/notes/screen/edit_note.dart';
import 'package:firstflutter/notes/service/note_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ViewNoteScreen extends StatefulWidget {
  const ViewNoteScreen({super.key});

  @override
  State<ViewNoteScreen> createState() => _ViewNoteScreenState();
}

class _ViewNoteScreenState extends State<ViewNoteScreen> {
  final NoteService _noteService = NoteService();
  void deleteNote({
    required String noteId,
  }) {
    _noteService.deleteNote(context: context, noteId: noteId);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    return Scaffold(
      appBar: AppBar(
        title: const Text("View note"),
      ),
      body: ListView.builder(
          itemCount: user.notes.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final data = user.notes[index];
            return Card(
              elevation: 10,
              child: Container(
                height: 250,
                width: 300,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        height: 140,
                        width: double.infinity,
                        color: Colors.white,
                        child: Text(
                          data['noteDescription'],
                          style: const TextStyle(
                            fontSize: 20,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MaterialButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                  context, NoteEditScreen.routeName,
                                  arguments: {
                                    "noteId": data['_id'],
                                    "noteDescription": data['noteDescription']
                                  });
                            },
                            height: 50,
                            color: Colors.blue,
                            minWidth: 100,
                            elevation: 4,
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  Icons.edit,
                                  color: Colors.yellow,
                                ),
                                SizedBox(
                                  width: 20,
                                ),
                                Text(
                                  "Edit Text",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          MaterialButton(
                            onPressed: () {
                              deleteNote(
                                noteId: data['_id'],
                              );
                            },
                            height: 50,
                            color: Colors.blue,
                            minWidth: 100,
                            elevation: 4,
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  Icons.delete_forever_outlined,
                                  color: Colors.redAccent,
                                ),
                                SizedBox(
                                  width: 20,
                                ),
                                Text(
                                  "Delete Text",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.pushNamed(context, AddNoteScreen.routeName);
        },
      ),
    );
  }
}
