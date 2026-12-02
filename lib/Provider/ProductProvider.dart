import 'package:demo/Model/ProductModel.dart';
import 'package:demo/Services/ProductServices.dart';
import 'package:flutter/material.dart';

class Productprovider extends ChangeNotifier{

  Productmodel ?productmodel;

  GetProduct()async{
    productmodel = await Productservices.GetProduct();
    notifyListeners();
  }
}