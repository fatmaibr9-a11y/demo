import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
   CustomTextField({super.key,required this.Title,required this.obcureText,required this.picon,this.controller,this.onpresssuffix,this.sicon,this.validate});
  final String Title ;
   final IconData picon;
   final IconData ?sicon;
   final VoidCallback ?onpresssuffix;
  final bool obcureText;
  final String? Function(String?)? validate;
  final TextEditingController ?controller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validate,
       obscureText: obcureText,
      decoration: InputDecoration(
        hint: Text(Title),
        prefixIcon: Icon(picon,color: CupertinoColors.inactiveGray,),
        suffixIcon: Icon(sicon,color: CupertinoColors.inactiveGray,),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}