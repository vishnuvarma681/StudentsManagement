import 'package:flutter/material.dart';

class TextFields extends StatelessWidget{
  String name = "";
  TextEditingController? controller ;
  TextFields(String name, TextEditingController controller){
    this.name = name;
    this.controller= controller;
  }

  @override
  Widget build(BuildContext context) {
    return  TextField(
          controller: controller,
        decoration: InputDecoration(
          labelText: name,
          prefixIcon: Icon(Icons.person),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide:BorderSide(
                  color: Colors.grey.shade700,
                  width: 4
              )
          ),
        ),
    );
  }
}