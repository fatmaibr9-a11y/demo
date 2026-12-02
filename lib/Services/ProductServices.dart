import 'package:demo/Model/AuthenModel.dart';
import 'package:demo/Model/ProductModel.dart';
import 'package:dio/dio.dart';

class Productservices {


  static Dio dio = Dio();

  static Future<Productmodel>GetProduct()async{
   Response response = await dio.get("https://e-shoppingapi.runasp.net/api/products");
   return Productmodel.fromjson(response.data);
  }
}