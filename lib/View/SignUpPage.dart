import 'package:demo/Custom/CustomEleveted.dart';
import 'package:demo/Custom/CustomTextFeild.dart';
import 'package:demo/Model/AuthenModel.dart';
import 'package:demo/Provider/AuthenProvider.dart';
import 'package:demo/View/ProductPage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Signuppage extends StatelessWidget {
   Signuppage({super.key});
   TextEditingController Email = TextEditingController();
   TextEditingController Username = TextEditingController();
   TextEditingController Phone = TextEditingController();
   TextEditingController Password = TextEditingController();
   GlobalKey<FormState> keyy = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    Authenprovider authenprovider = Provider.of<Authenprovider>(listen: false ,context);
    return Scaffold(
      body: Center(
        child: Form(
        key: keyy,
          child: Column(
            children: [
            //  Image.network("")
              Text("Register",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
              Text("Please Enter Your Data",style: TextStyle(color: Colors.black),),
              CustomTextField(
                Title: "UserName",
                 obcureText: false,
                  picon: Icons.person,
                  controller: Username,
                  validate: (username){
                    if(username!.isEmpty==true){
                      return "Please Enter Data";
                    }
                  },
                  ),
                  SizedBox(height: 5,),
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
                Title: "Phone",
                 obcureText: false,
                  picon: Icons.phone,
                  controller: Phone,
                  validate: (phone) {
                    if(phone!.isEmpty==true){
                      return "Please Enter Data";
                    }
                     if(phone.length <11){
                      return "Please Enter more than 11 number";
                    }
                  },
                  ),
                      SizedBox(height: 5,),
                    CustomTextField(
                Title: "Password",
                 obcureText: false,
                  picon: Icons.lock,
                  sicon: Icons.visibility_off,
                  controller: Password,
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
               await   authenprovider.SignUpProvider(Username.text,Email.text, Password.text,Phone.text);

                  if(authenprovider.authenmodel!.status ==true){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${authenprovider.authenmodel!.message}")));
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> Productpage()));
                   // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${authenprovider.authenmodel!.message}")));
                  }else{
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${authenprovider.authenmodel!.message}")));
                  }
                }

               }, name: "Sign Up"),
          
                  
          
          
            ],
          ),
        ),
      ),

    );
  }
}