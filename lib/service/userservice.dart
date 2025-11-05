import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/users.dart';

class UserService {
  final String baseUrl = "http://localhost:8080/api/user"; // Change for mobile/emulator

  Future<Map<String, dynamic>> registerUser(User user) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    return {
      "status": response.statusCode,
      "body": jsonDecode(response.body),
    };
  }

  Future<Map<String, dynamic>> loginUser(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return {
      "status": response.statusCode,
      "body": jsonDecode(response.body),
    };
  }
}
