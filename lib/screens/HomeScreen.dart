import 'dart:math';

import 'package:flutter/material.dart';
import 'package:notes/screens/dialogueScreen/EditNotePage.dart';
import 'package:notes/screens/dialogueScreen/NotePage.dart';
import 'package:shared_preferences/shared_preferences.dart';


class MyHomePage extends StatefulWidget {
   MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyHomePage> {
  List<String> notes = [];
  int count = 0 ;


  @override

  void initState(){
    super.initState();
    loadNotes();
  }

  Future <void> loadNotes()async{
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      notes = prefs.getStringList('notes',)??[];
    });
  }

   Future <void> deleteNotes(int index)async{
    final prefs = await SharedPreferences.getInstance();
    setState(() {
    notes.removeAt(index);
      
    });
    await prefs.setStringList('notes', notes);

   }


  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("Quick Notes",style: TextStyle(fontStyle: FontStyle.italic,color: Colors.blue,fontSize: 32,fontWeight: FontWeight.bold,shadows: [
          Shadow(
            offset: Offset(2.0, 2.0),
            blurRadius: 5.0,
            color: Colors.blue
          )
        ]),),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ()async {
          await Navigator.push(
            context, MaterialPageRoute(
              builder: (_)=>AddNotePage()));
              loadNotes();
        },
        child: Icon(Icons.add,color: Colors.blueAccent,),
        focusColor: Colors.white,),

// body working lists
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context,index){
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child:
                 ListTile(
  title: Text(
    notes[index].split('\n')[0], // note text
    style: TextStyle(fontWeight: FontWeight.bold),
  ),
  subtitle: Text(
    notes[index].split('\n').last, // date time
    style: TextStyle(fontSize: 12, color: Colors.grey),
  ),

                  trailing: Row(
                      mainAxisSize:MainAxisSize.min,

                    children: [
                      IconButton(
  icon: Icon(Icons.edit, color: Colors.grey),
  onPressed: () async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditNotePage(
          note: notes[index],
          index: index,
        ),
      ),
    );

    loadNotes(); // 👈 edit mudinju thirumba vandha refresh
  },
),

                    IconButton(
                    onPressed:()=> deleteNotes(index), 
                    icon: Icon(Icons.delete,color: Colors.red,)
                    ),
                    ],
                  )
                    
                ),
              ),
            ),
          );
      }),
    );
  }
}