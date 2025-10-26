
import 'package:employe_details_app_api/controller/user_controller.dart';
import 'package:employe_details_app_api/model/user_model.dart';
import 'package:employe_details_app_api/pages/screen_details.dart';
import 'package:flutter/material.dart';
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

  List<Users> userModel = [];

  myUsers(){
    userItems().then((value){
      userModel = value;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    myUsers();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
         body: ListView.builder(
             itemCount: userModel.length,
             itemBuilder: (context, index) {
               final user = userModel[index];
               return GestureDetector(
                 onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context) => ScreenDetails(user: user),));
                 },
                 child: Card(
                   child: ListTile(
                     leading: CircleAvatar(
                       backgroundImage: NetworkImage(user.image.toString()),
                     ),
                     title: Text(user.username.toString()),
                     subtitle: Text(user.email.toString()),
                   ),
                 ),
               );
             },),
      ),
    );
  }
}
