import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class AddNotePage extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  //save panrathu lists

  Future <void> saveNote(String Text)async{
    final prefs = await SharedPreferences.getInstance();
    List<String> notes = prefs.getStringList('notes',)??[];
    String dateTime = DateFormat('dd-mm-yyyy hh:mm a').format(DateTime.now());
    
    notes.add("$Text\n$dateTime");
    await prefs.setStringList("notes", notes);
  }


  AddNotePage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('Add Note'),),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Enter Note',
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width *0.6,
                height: 50,
                child: ElevatedButton(onPressed: ()async{
                await saveNote(controller.text);
                Navigator.pop(context);
              }, child: Text('Save')),
              )
            )

          ],
        ),
      ),
    );
  }
}