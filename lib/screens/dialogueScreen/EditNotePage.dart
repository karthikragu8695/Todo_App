import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';


class EditNotePage extends StatefulWidget {
  final String note;
  final int index;

  EditNotePage({required this.note, required this.index});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    String Text = widget.note.split('\n')[0];
    controller = TextEditingController(text: Text); // OLD VALUE
  }

  Future<void> updateNote() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> notes = prefs.getStringList('notes') ?? [];
    String editdateTime = DateFormat('dd-mm-yyyy hh:mm a').format(DateTime.now());

    notes[widget.index] = "${controller.text}\n$editdateTime"; // EDIT HERE

    await prefs.setStringList('notes', notes);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Note")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(controller: controller,
            decoration: InputDecoration(
              hintText: 'Edit Note',
              border: OutlineInputBorder(),
              focusColor: Colors.blue
            ),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              height: 50,
              child: ElevatedButton(
              onPressed: updateNote,
              child: Text("Update"),
            ),
            )
          )
        ],
      ),
    );
  }
}
