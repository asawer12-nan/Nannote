import '../models/note_model.dart';


class LocalStorageService {


static final LocalStorageService instance =

LocalStorageService._internal();



LocalStorageService._internal();



final List<NoteModel> _notes = [];



Future<void> saveNote(

NoteModel note

) async {


_notes.add(note);


}



Future<List<NoteModel>> getNotes()

async {


return _notes;


}



Future<void> deleteNote(

String id

) async {


_notes.removeWhere(

(note)=> note.id == id

);


}



}
