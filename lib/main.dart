import 'package:demo/Provider/AuthenProvider.dart';
import 'package:demo/Provider/CartProvider.dart';
import 'package:demo/Provider/ProductProvider.dart';
import 'package:demo/View/CartPage.dart';
import 'package:demo/View/LoginPage.dart';
import 'package:demo/View/ProductPage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context)=> Productprovider(),),
      ChangeNotifierProvider(create: (context)=> Authenprovider(),),
      ChangeNotifierProvider(create: (context)=> Cartprovider(),),
    ],
     
    child:  MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Loginpage(),
    );
  }
}