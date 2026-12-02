import 'package:demo/Model/ProductModel.dart';
import 'package:demo/Provider/ProductProvider.dart';
import 'package:demo/View/CartPage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Productpage extends StatelessWidget {
  const Productpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping"),
        backgroundColor: const Color.fromARGB(255, 3, 40, 103),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {
             Navigator.push(context, MaterialPageRoute(builder: (context)=> Cartpage()));
          }, icon: Icon(Icons.shopping_cart)),
        ],
      ),
      body: Consumer<Productprovider>(
        builder: (context, value, child) {
          if (value.productmodel == null) {
            value.GetProduct();
            return Center(child: CircularProgressIndicator());
          }
          return GridView.builder(
            itemCount: value.productmodel!.data.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) => GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },

              child: Card(
                child: Column(
                  children: [
                    Image.network(
                      value.productmodel!.data[index]["image"],
                      height: 50,
                      width: 100,
                    ),
                    SizedBox(height: 20),
                    Text(value.productmodel!.data[index]["name"]),
                    SizedBox(height: 20),
                    Text(value.productmodel!.data[index]["description"], overflow: TextOverflow.ellipsis,),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Text("${value.productmodel!.data[index]["price"]}"),
                        SizedBox(width: 50),
                        ElevatedButton(onPressed: () {
                        
                        }, child: Text("Add")),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
