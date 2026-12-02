import 'package:demo/Provider/CartProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Cartpage extends StatelessWidget {
  const Cartpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Cart"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 5, 30, 75),
      ),
       body: Consumer<Cartprovider>
       (
        builder:(context, value, child) {
          if(value.cartmodel == null){
             value.GetProvider();
             return CircularProgressIndicator();
          }
            return Text("fghjl");
        }
       ),
    );
  }
}