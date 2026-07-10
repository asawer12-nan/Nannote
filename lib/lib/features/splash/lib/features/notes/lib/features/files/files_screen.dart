import 'package:flutter/material.dart';


class FilesScreen extends StatelessWidget {


const FilesScreen({super.key});



@override
Widget build(BuildContext context){


return Scaffold(


appBar:

AppBar(

title:

const Text(

"Files 📂"

),

backgroundColor:

const Color(0xff7B2CBF),

),



body:

Center(

child:

Column(

mainAxisAlignment:

MainAxisAlignment.center,


children:[


const Icon(

Icons.folder,

size:80,

color:

Color(0xff7B2CBF),

),



const SizedBox(height:20),



const Text(

"No files yet",

style:

TextStyle(

fontSize:20,

),

),



const SizedBox(height:30),



ElevatedButton.icon(

icon:

const Icon(Icons.upload_file),


label:

const Text(

"Add File"

),



onPressed:(){



},



),



],


),


),


);


}


}
