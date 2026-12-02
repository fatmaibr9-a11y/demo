import 'dart:ui';

import 'package:demo/Model/CartModel.dart';
import 'package:demo/Services/CartServices.dart';
import 'package:flutter/material.dart';

class Cartprovider extends ChangeNotifier{

  Cartmodel ?cartmodel;

  GetProvider()async{
    cartmodel = await Cartservices.GetCart();
    notifyListeners();

  }
   AddProvider(int quantity , int productId)async{
    await Cartservices.addCart(quantity,productId);
    await GetProvider();
  }
    PutProvider(int quantity , int productId)async{
    await Cartservices.PutCart(quantity,productId);
    await GetProvider();
  }
    DeleteProvider( int productId)async{
    await Cartservices.DeleteCart(productId);
    await GetProvider();
  }
}