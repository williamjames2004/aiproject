import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/config/app_endpoints.dart';

class AuthRepositoryImpl {
  final String apiUrl = AppEndpoints.login;

  Future<Map<String, dynamic>> login(String email, String password) async {
    var response = await http.post(
      Uri.parse(apiUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }
}