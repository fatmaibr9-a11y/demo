class Authenmodel {

bool ?status ;
String message;
  Map<String,dynamic> data ;
 Authenmodel({required this.data,required this.message, this.status});
  factory Authenmodel.fromjson(Map<String,dynamic>json){
    return Authenmodel(data: json["data"], message: json["message"], status: json["status"]);
  }
}