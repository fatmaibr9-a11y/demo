import 'package:demo/Custom/CustomEleveted.dart';
import 'package:demo/Custom/CustomTextFeild.dart';
import 'package:demo/Provider/AuthenProvider.dart';
import 'package:demo/View/ProductPage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Loginpage extends StatelessWidget {
   Loginpage({super.key});
TextEditingController Email = TextEditingController();
TextEditingController password = TextEditingController();
GlobalKey<FormState> keyy = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    Authenprovider authenprovider = Provider.of<Authenprovider>(listen: false ,context);
    return  Scaffold(
      body: Center(
        child: Form(
        key: keyy,
          child: Column(
            children: [
            //  Image.network("")
              Text("Register",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
              Text("Please Enter Your Data",style: TextStyle(color: Colors.black),),
             
                    CustomTextField(
                Title: "Email",
                 obcureText: false,
                  picon: Icons.email,
                  controller: Email,
                  validate: (email) {
                    if(email!.isEmpty==true){
                      return "Please Enter Data";
                    }
                     if(email.contains("@") ==false){
                      return "Please Enter @";
                    }
                  },
                  ),
            
                      SizedBox(height: 5,),
                    CustomTextField(
                Title: "Password",
                 obcureText: false,
                  picon: Icons.lock,
                  sicon: Icons.visibility_off,
                  controller: password,
                  validate: (password) {
                    if(password!.isEmpty==true){
                      return "Please Enter Data";
                    }
                     if(password.length <8){
                      return "Please Enter more than 11 number";
                    }
                  },
                  ),
                
               CustomElevatedButton(onPressed: ()async{
                if(keyy.currentState!.validate()){
               await   authenprovider.LoginProvider(Email.text, password.text);

                  if(authenprovider.authenmodel!.status ==true){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${authenprovider.authenmodel!.message}")));
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> Productpage()));
                   // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${authenprovider.authenmodel!.message}")));
                  }else{
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${authenprovider.authenmodel!.message}")));
                  }
                }

               }, name: "Log In"),
            ],
          
          ),
          
        ),
      ),

    );
  }
}