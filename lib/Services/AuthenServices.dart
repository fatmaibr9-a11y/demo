import 'package:demo/Model/AuthenModel.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authenservices {


  static Dio dio = Dio();

  static Future<Authenmodel>SignUpServices(String Username , String Email , String Password , String Phone)async{

    try{
      Response response = await dio.post("https://e-shoppingapi.runasp.net/api/auth/register",data: {
        "UserName ":Username,
        "Email":Email,
        "Password":Password,
        "Phone":Phone,
      }
      );
      return Authenmodel.fromjson(response.data);
    }on DioException catch(e){
      throw Exception(e);
    }catch(e){
      throw Exception(e);
    }
  }
  static Future<Authenmodel>LoginServices( String Email , String Password )async{

    try{
      Response response = await dio.post("https://e-shoppingapi.runasp.net/api/auth/login",data: {

        "Email":Email,
        "Password":Password,

      }
      );
      print(response.data["data"]["token"]);


      SharedPreferences prefs = await SharedPreferences.getInstance();

       await prefs.setString('token',response.data["data"]["token"]);

      return Authenmodel.fromjson(response.data);

    }on DioException catch(e){
      throw Exception(e);
    }catch(e){
      throw Exception(e);
    }
  }


}