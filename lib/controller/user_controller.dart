// import 'dart:convert';
//
// import 'package:employe_details_app_api/model/user_model.dart';
// import 'package:http/http.dart' as http;
//
//  List<personModel> persons = [];
//
// class ProductController {
//   Future fetchUserData() async {
//     final response =await http.get(Uri.parse("https://dummyjson.com/users"));
//
//     if(response.statusCode == 200){
//       final data = jsonDecode(response.body);
//       final List userList = data['users'];
//
//       persons = userList.map((userJson) => userModel.fromJson(userJson) ,)
//     }
//
//   }
// }



import 'dart:convert';
import 'package:employe_details_app_api/model/user_model.dart';
import 'package:http/http.dart' as http;

userItems() async {
  final response = await http.get(Uri.parse("https://dummyjson.com/users"));

  if(response.statusCode == 200){
    final data = jsonDecode(response.body);
    var user = personModel.fromJson(data);
    return user.users;
  }
}