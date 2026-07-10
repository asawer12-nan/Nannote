import 'dart:io';


class OfflineFileService {


static final OfflineFileService instance =

OfflineFileService._internal();



OfflineFileService._internal();



Future<Directory> getAppDirectory() async {


final directory = Directory(

"NannoteFiles"

);



if(!await directory.exists()){

await directory.create();

}


return directory;


}




Future<String> saveFile(File file) async {


final directory = await getAppDirectory();



final newPath =

"${directory.path}/${file.path.split('/').last}";



final savedFile = await file.copy(newPath);



return savedFile.path;


}




Future<void> deleteFile(String path) async {


final file = File(path);



if(await file.exists()){

await file.delete();

}


}



}
