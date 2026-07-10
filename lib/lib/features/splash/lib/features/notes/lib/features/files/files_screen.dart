import 'package:flutter/material.dart';
import '../../models/file_model.dart';

import '../../services/file_storage_service.dart';

import 'package:file_picker/file_picker.dart';

class FilesScreen extends StatefulWidget {

const FilesScreen({super.key});



@override
State<FilesScreen> createState() => _FilesScreenState();

}
class _FilesScreenState extends State<FilesScreen> {


Future<void> pickFile() async {


final result = await FilePicker.platform.pickFiles();


if(result != null){


final file = result.files.first;


final newFile = FileModel(

id: DateTime.now().toString(),

name: file.name,

type: file.extension ?? "unknown",

path: file.path ?? "",

size: file.size,

createdAt: DateTime.now(),

offlineAvailable: true,

);


await FileStorageService.instance.addFile(newFile);


}


}


@override
Widget build(BuildContext context){

//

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

pickFile();

},



),



],


),


),


);


}


}
