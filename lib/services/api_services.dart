import 'dart:convert';

import 'package:easy_mart/models/user_model.dart';
import "package:http/http.dart" as http;

class ApiServices {
  static const String baseUrl = "https://dummyjson.com";
  // static const String baseUrl = "https://jsonplaceholder.typicode.com";

  Future<List<User>> fetchUsers() async {
    final response = await http.get(Uri.parse('$baseUrl/users'));
    print(response.statusCode);
    if (response.statusCode == 200) {
      // final List data = json.decode(response.body);
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final List users = jsonData['users'];
      return users.map((user) => User.fromJson(user)).toList();
    } else {
      throw Exception("Failed to Load Users");
    }
  }
}
