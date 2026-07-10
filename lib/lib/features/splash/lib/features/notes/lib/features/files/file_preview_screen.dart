import 'package:flutter/material.dart';

import '../../models/file_model.dart';


class FilePreviewScreen extends StatelessWidget {


final FileModel file;


const FilePreviewScreen({

super.key,

required this.file,

});


@override
Widget build(BuildContext context){


return Scaffold(


appBar: AppBar(

title:

Text(file.name),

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


Icon(

Icons.insert_drive_file,

size:100,

color:

const Color(0xff7B2CBF),

),



const SizedBox(height:20),



Text(

file.name,

style:

const TextStyle(

fontSize:20,

fontWeight: FontWeight.bold,

),

),



const SizedBox(height:10),



Text(

file.category,

style:

const TextStyle(

fontSize:18,

),

),



const SizedBox(height:30),



const Text(

"Preview coming soon 🚀",

),


],


),

),


);


}


}
