import 'package:flutter/material.dart';

import '../../models/note_model.dart';

import '../../services/local_storage_service.dart';



class NotesScreen extends StatefulWidget {


const NotesScreen({super.key});



@override
State<NotesScreen> createState()

=> _NotesScreenState();

}



class _NotesScreenState extends State<NotesScreen>{



final storage = LocalStorageService.instance;


List<NoteModel> notes = [];



final controller = TextEditingController();



@override
void initState(){

super.initState();

loadNotes();

}



Future<void> loadNotes() async {


final data = await storage.getNotes();


setState((){


notes=data;


});


}



Future<void> addNote() async {



if(controller.text.trim().isEmpty)

return;



final note = NoteModel(

id:

DateTime.now()

.toString(),


title:

"New Note",


content:

controller.text,


createdAt:

DateTime.now(),

);



await storage.saveNote(note);



controller.clear();



loadNotes();



}



Future<void> deleteNote(String id) async {


await storage.deleteNote(id);


loadNotes();


}



@override
Widget build(BuildContext context){


return Scaffold(


appBar:

AppBar(

title:

const Text(

"Notes 📝"

),

backgroundColor:

const Color(0xff7B2CBF),

),



floatingActionButton:

FloatingActionButton(

backgroundColor:

const Color(0xff7B2CBF),


child:

const Icon(Icons.add),



onPressed:(){



showDialog(

context:context,

builder:(context){


return AlertDialog(


title:

const Text(

"New Note"

),



content:

TextField(

controller:

controller,


maxLines:5,


decoration:

const InputDecoration(

hintText:

"Write something..."

),

),



actions:[


TextButton(

onPressed:(){

Navigator.pop(context);

},

child:

const Text("Cancel"),

),



TextButton(

onPressed:(){


addNote();


Navigator.pop(context);


},

child:

const Text("Save"),

),


],



);


},


);


},


),



body:


notes.isEmpty

?

const Center(

child:

Text(

"No Notes Yet 📝"

),

)



:

ListView.builder(

itemCount:

notes.length,


itemBuilder:

(context,index){



final note=notes[index];



return Card(

child:

ListTile(



title:

Text(

note.title

),



subtitle:

Text(

note.content

),



trailing:

IconButton(

icon:

const Icon(Icons.delete),


onPressed:(){

deleteNote(note.id);

},

),



),


);



},



),



);



}



}
