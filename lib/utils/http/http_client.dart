import 'dart:convert';
import 'package:http/http.dart' as http;

class CustomHttpClient {

  static final CustomHttpClient _instance = CustomHttpClient._internal();

  factory CustomHttpClient() {
    return _instance;
  }
  CustomHttpClient._internal();


  Future<Map<String, dynamic>> get(String url) async {
    final response = await http.get(Uri.parse(url));
    return json.decode(response.body);
  }

  Future<Map<String, dynamic>> post(String url, Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(body),
    );
    return json.decode(response.body);
  }

  Future<Map<String, dynamic>> put(String url, Map<String, dynamic> body) async {
    final response = await http.put(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(body),
    );
    return json.decode(response.body);
  }

  Future<Map<String, dynamic>> delete(String url) async {
    final response = await http.delete(Uri.parse(url));
    return json.decode(response.body);
  }
}