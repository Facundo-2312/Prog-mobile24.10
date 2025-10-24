class Auto{
  int? id;
  String marca;
  String color;

  
Auto({this.id, required this.marca, required this.color});

Map<String, dynamic> toMap(){
  return {
    "id": id,
    "marca": marca,
    "color": color
  };
}

factory Auto.fromMap(Map<String, dynamic> map) {
  return Auto(
    id: map ['id'] ,
    marca: map ['marca'],
    color: map ['map'] 
    );
  }
}