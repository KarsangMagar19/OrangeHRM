import 'package:firstflutter/common/common_button.dart';
import 'package:firstflutter/notes/service/note_service.dart';
import 'package:flutter/material.dart';

import '../../utils/utils.dart';

class AddNoteScreen extends StatefulWidget {
  static const String routeName = "/add-note-screen";
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final TextEditingController noteController = TextEditingController();
  final NoteService _noteService = NoteService();
  void addNote() {
    _noteService.addNote(
        context: context, noteDescription: noteController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Note Screen"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextFormField(
              controller: noteController,
              maxLines: 8,
              decoration: const InputDecoration(
                hintText: "Write here",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            CommonbButton(
                onTap: () {
                  if (noteController.text.isNotEmpty) {
                    addNote();
                  } else {
                    showSnackBar(context, "ERTYUI");
                  }
                },
                text: "Submit Text")
          ],
        ),
      ),
    );
  }
}
