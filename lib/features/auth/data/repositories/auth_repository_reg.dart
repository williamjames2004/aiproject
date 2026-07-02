import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/config/app_endpoints.dart';

class AuthRepositoryReg {
  final String apiUrl = AppEndpoints.register;

  Future<Map<String, dynamic>> register(
      String name,
      String mobileno,
      String email,
      String country,
      String password,
      String conpass
      ) async {
    var response = await http.post(
      Uri.parse(apiUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "email": email,
        "phoneno": mobileno,
        "country": country,
        "password": password,
        "confirmPassword": conpass,
      }),
    );

    return jsonDecode(response.body);
  }
}