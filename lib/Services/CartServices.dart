import 'package:demo/Model/AuthenModel.dart';
import 'package:demo/Model/CartModel.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Cartservices {

  static Dio dio = Dio();
  static Future<Cartmodel> GetCart()async{
    try{

    
   Response response = await dio.get("https://e-shoppingapi.runasp.net/api/Cart");
///ab3et el token fe el url
        print(response.data);
        //mm

      return Cartmodel.fromjson(response.data);
    }on DioException catch(e){
      throw Exception(e);
    }catch(e){
       throw Exception(e);
    }
  }

  static Future<void> addCart(int productId, int quantity)async{

   Response response = await dio.post("https://e-shoppingapi.runasp.net/api/Cart",data :{
    "quantity":quantity,
    "productId":"productId",
   });
   // Cartmodel.fromjson(response.data);
  }
  static Future<void> PutCart(int quantity ,int productId)async{

   Response response = await dio.put("https://e-shoppingapi.runasp.net/api/Cart${productId}",data :{
    "quantity":quantity,
  
   });
   //Cartmodel.fromjson(response.data);
  }
  static Future<void> DeleteCart(int productId)async{

   Response response = await dio.delete("https://e-shoppingapi.runasp.net/api/Cart${productId}",data :{
    
  
   });
  // Cartmodel.fromjson(response.data);
  }



}