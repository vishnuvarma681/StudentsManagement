import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:studentsapp/AddStudent.dart';
import 'package:studentsapp/Resources/TextFields.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List students = [];
  
  Future<void> getStudents() async{
    final url = Uri.parse("http://10.0.2.2:8080/all");

    final response = await http.get(url);

    if(response.statusCode == 200){
      setState(() {
        students = jsonDecode(response.body);
      });
    }else{
      print("Data Not Laoded Correctly");
    }
  }

  Future<void> deleteStudent(int id) async{
    final url = Uri.parse("http://10.0.2.2:8080/delete/$id");
    final response = await http.delete(url);
    if(response.statusCode == 200){
      print("Student Deleted Successful");
      getStudents();
    }else{
      print("Deletion failed");
    }
  }

  @override
  void initState() {
    super.initState();
    getStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade400,
      appBar: AppBar(
        title: Text("S T U D E N T S"),
        centerTitle: true,
        backgroundColor: Colors.grey.shade400,
      ),

      floatingActionButton: FloatingActionButton.large(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AddStudent()));
        },
        child: const Icon(Icons.add,size: 60,),
      ),

      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 10,
            shadowColor: Colors.grey,
            color: Colors.grey.shade300,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            child: Container(
              padding: EdgeInsets.all(10.00),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.pinkAccent.shade700,
                    child: Icon(Icons.person,size: 35 ,color: Colors.white),
                  ),

                  const SizedBox(width: 30),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text(students[index]["name"],style: TextStyle(
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.bold,
                      ),),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Age : ${students[index]["age"]} Years",style: TextStyle(
                              fontSize: 15,
                              fontStyle: FontStyle.italic,
                            ),),
                            const SizedBox(width: 10),
                            Text("City : ${students[index]["city"]}",style: TextStyle(
                              fontSize: 15,
                              fontStyle: FontStyle.italic,
                            ),),
                            const SizedBox(width: 10),
                            Text("Mobile :${students[index]["mobile"]}",style: TextStyle(
                              fontSize: 15,
                              fontStyle: FontStyle.italic,
                            ),),
                          ],
                        )
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      deleteStudent(students[index]["id"]);
                    },
                      child: Icon(Icons.delete)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
