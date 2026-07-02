import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:studentsapp/main.dart';

import 'Resources/TextFields.dart';

import 'package:http/http.dart' as http;


class AddStudent extends StatelessWidget {

  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  String name = "";

  Future<void> saveStudent(BuildContext context) async {
    final url = Uri.parse("http://10.0.2.2:8080/add");
    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
        body: jsonEncode({
            "name" : nameController.text,
            "age" :  ageController.text,
            "city" : cityController.text,
            "mobile" : mobileController.text,
        }),
    );
    if(response.statusCode == 200){
      print("Student Saved Successfully");
    }else{
      print("Student Not Saved");
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MyHomePage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade400,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade400,
        title: Text("Add Student"),
        centerTitle: true,
      ),

      body: Container(
        height: 400,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextFields("Enter Your name", nameController),
            SizedBox(height: 10),
            TextFields("Enter Your age",ageController),
            SizedBox(height: 10),
            TextFields("Enter City",cityController),
            SizedBox(height: 10),
            TextFields("Enter Your Mobile Number",mobileController),

            SizedBox(
              height: 50,
            ),

            InkWell(
              onTap: (){
                saveStudent(context);
                },
              child: Container(
                height: 50,
                width: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.00),
                  color: Colors.deepPurple.shade500,
                  boxShadow: [BoxShadow(
                    color: Colors.black,
                    blurRadius: 7,
                    spreadRadius: 2
                  )],
                ),
                child: Center(child: Text("Save",style: TextStyle(
                  fontSize: 25,
                  color: Colors.black,
                ),)),
              ),
            )
          ],
        ),
      ),
    );
  }
}