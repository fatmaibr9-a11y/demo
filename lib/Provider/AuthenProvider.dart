import 'package:demo/Model/AuthenModel.dart';
import 'package:demo/Services/AuthenServices.dart';
import 'package:flutter/material.dart';

class Authenprovider extends ChangeNotifier{


Authenmodel ?authenmodel;

SignUpProvider(String Username , String Email , String Password , String Phone)async{
 authenmodel=  await Authenservices.SignUpServices(Username, Email, Password, Phone);
  notifyListeners();
}
LoginProvider( String Email , String Password )async{
 authenmodel=await Authenservices.LoginServices( Email, Password);
  //notifyListeners();
}
}