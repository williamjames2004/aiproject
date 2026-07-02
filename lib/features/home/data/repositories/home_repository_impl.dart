import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/config/app_endpoints.dart';
class HomeRepositoryImpl {
  final String apiUrl = AppEndpoints.userdata;
  Future<Map<String, dynamic>> fetchData(String email) async {
    var response = await http.post(
      Uri.parse(apiUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
      }),
    );
    return jsonDecode(response.body);
  }
}