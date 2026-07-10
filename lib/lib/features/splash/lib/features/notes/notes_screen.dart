import 'package:flutter/material.dart';



class NotesScreen extends StatefulWidget {


const NotesScreen({super.key});



@override
State<NotesScreen> createState()

=> _NotesScreenState();


}



class _NotesScreenState

extends State<NotesScreen>{



final List<String> notes=[];



final controller =

TextEditingController();



void addNote(){


if(controller.text.isEmpty)

return;



setState((){


notes.add(controller.text);


controller.clear();


});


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


decoration:

const InputDecoration(

hintText:

"Write your note..."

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

"No Notes Yet"

),

)



:

ListView.builder(

itemCount:

notes.length,


itemBuilder:

(context,index){



return Card(

child:

ListTile(

title:

Text(

notes[index],

),


),

);


},

),



);


}


}
