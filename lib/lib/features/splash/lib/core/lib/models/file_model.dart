class FileModel {


final String id;

final String name;

final String type;

final String path;

final int size;

final DateTime createdAt;

final bool offlineAvailable;
final String category;


FileModel({

required this.id,

required this.name,

required this.type,

required this.path,

required this.size,

required this.createdAt,

required this.offlineAvailable,
required this.category,
});



Map<String,dynamic> toMap(){


return {


"id":id,

"name":name,

"type":type,

"path":path,

"size":size,

"createdAt":

createdAt.toIso8601String(),

"offlineAvailable":

offlineAvailable,
"category":

category,

};


}



factory FileModel.fromMap(

Map<String,dynamic> map

){


return FileModel(


id:map["id"],


name:map["name"],


type:map["type"],


path:map["path"],


size:map["size"],


createdAt:

DateTime.parse(

map["createdAt"]

),


offlineAvailable:

map["offlineAvailable"],

category:

map["category"] ?? "Personal",
);


}



}
