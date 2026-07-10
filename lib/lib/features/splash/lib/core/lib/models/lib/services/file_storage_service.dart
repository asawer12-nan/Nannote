import '../models/file_model.dart';



class FileStorageService {



static final FileStorageService instance =

FileStorageService._internal();



FileStorageService._internal();



final List<FileModel> _files = [];



Future<void> addFile(

FileModel file

) async {


_files.add(file);


}



Future<List<FileModel>> getFiles()

async {


return _files;


}



Future<void> deleteFile(

String id

) async {


_files.removeWhere(

(file)=>file.id == id

);


}



}
