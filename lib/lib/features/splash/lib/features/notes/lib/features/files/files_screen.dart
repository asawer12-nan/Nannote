import 'package:flutter/material.dart';

import '../../models/file_model.dart';

import '../../services/file_storage_service.dart';
import '../../services/offline_file_service.dart';

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'file_preview_screen.dart';


class FilesScreen extends StatefulWidget {


const FilesScreen({super.key});



@override
State<FilesScreen> createState() => _FilesScreenState();


}



class _FilesScreenState extends State<FilesScreen> {


final storage = FileStorageService.instance;


List<FileModel> files = [];
List<FileModel> filteredFiles = [];
final List<String> categories = [

"Medical 🩺",

"University 🎓",

"School 📚",

"Work 💼",

"Personal 📌",

];


String selectedCategory = "Personal 📌";
    String selectedFilter = "All";
TextEditingController searchController = TextEditingController();
IconData getFileIcon(String type){

switch(type.toLowerCase()){


case "pdf":
return Icons.picture_as_pdf;


case "doc":
case "docx":
return Icons.description;


case "ppt":
case "pptx":
return Icons.slideshow;


case "jpg":
case "png":
case "jpeg":
return Icons.image;


case "mp3":
case "wav":
return Icons.audio_file;


case "mp4":
return Icons.video_file;


default:
return Icons.insert_drive_file;

}

}

@override
void initState(){

super.initState();

loadFiles();

}



Future<void> loadFiles() async {


final data = await storage.getFiles();


setState((){

files = data;

filteredFiles = data;

});


}

Future<void> showCategoryDialog() async {

await showDialog(

context: context,

builder: (context){

return AlertDialog(

title: const Text("Choose category 📂"),


content:

DropdownButton<String>(

value: selectedCategory,


items:

categories.map((category){

return DropdownMenuItem(

value: category,

child: Text(category),

);

}).toList(),


onChanged: (value){

selectedCategory = value!;

Navigator.pop(context);

},

),


);

},

);

}

Future<void> pickFile() async {


final result = await FilePicker.platform.pickFiles();



if(result != null){


final file = result.files.first;
await showCategoryDialog();

final savedPath = await OfflineFileService.instance
    .saveFile(File(file.path!));


final newFile = FileModel(

id: DateTime.now().toString(),

name: file.name,

type: file.extension ?? "unknown",

path: savedPath,

size: file.size,

createdAt: DateTime.now(),

offlineAvailable: true,
category: selectedCategory,
);


await storage.addFile(newFile);
selectedFilter = "All";

loadFiles();

}

}

Future<void> deleteFile(String id) async {


await storage.deleteFile(id);


loadFiles();


}


void searchFiles(String value){

setState((){


filteredFiles = files.where((file){

return file.name
.toLowerCase()
.contains(value.toLowerCase());


}).toList();


});


}
void filterByCategory(String category){

setState((){


selectedFilter = category;


if(category == "All"){


filteredFiles = files;


}else{


filteredFiles = files.where((file){

return file.category == category;


}).toList();


}


});


}
@override
Widget build(BuildContext context){


return Scaffold(


appBar: AppBar(

title:

const Text("Files 📂"),

backgroundColor:

const Color(0xff7B2CBF),

),



floatingActionButton:

FloatingActionButton(

backgroundColor:

const Color(0xff7B2CBF),


child:

const Icon(Icons.upload_file),


onPressed:

pickFile,


),



body:
Column(

children:[


Padding(

padding: const EdgeInsets.all(12),

child:

TextField(

controller:

searchController,


onChanged:

searchFiles,


decoration:

const InputDecoration(

hintText:

"Search files 🔍",

prefixIcon:

Icon(Icons.search),

border:

OutlineInputBorder(),

),

),

),
SizedBox(

height:50,

child:

ListView(

scrollDirection: Axis.horizontal,

children:


[

"All",

...categories

].map((category){


return Padding(

padding:

const EdgeInsets.symmetric(horizontal:5),


child:

ChoiceChip(

label: Text(category),

selected:

selectedFilter == category,


onSelected:(_){

filterByCategory(category);

},


),

);


}).toList(),

),

),

Expanded(

child:

files.isEmpty

?

const Center(

child:

Text(

"No files yet 📂",

style:

TextStyle(fontSize:18),

),

)



:

ListView.builder(

itemCount:

filteredFiles.length,


itemBuilder:

(context,index){


final file = filteredFiles[index];


return Card(

child:

ListTile(
onTap: (){

Navigator.push(

context,

MaterialPageRoute(

builder:(context)=>

FilePreviewScreen(

file:file,

),

),

);

},


leading:

Icon(

getFileIcon(file.type),

color:

const Color(0xff7B2CBF),

),



title:

Text(

file.name,

),



subtitle:

Text(

"${file.type.toUpperCase()} • ${(file.size / 1024).toStringAsFixed(1)} KB\n"
"${file.category}\n"
"${file.createdAt.day}/${file.createdAt.month}/${file.createdAt.year}",

),



trailing:

IconButton(

icon:

const Icon(Icons.delete),


onPressed:(){

deleteFile(file.id);

},

),


),

);


},

),

),
        ],

),

);


}

}
