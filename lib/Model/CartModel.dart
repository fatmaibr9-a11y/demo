class Cartmodel {

  List<dynamic>data;
  Cartmodel({required this.data});

  factory Cartmodel.fromjson(Map<String,dynamic>json){
    return Cartmodel(data: json["data"]);
  }
}