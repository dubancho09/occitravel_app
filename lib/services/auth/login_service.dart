import 'dart:io';

import 'package:occi_travel_app/config/constants.dart';
import 'package:occi_travel_app/models/auth/login_model.dart';
import 'package:occi_travel_app/utils/http/http_client.dart';

class LoginService {
  final String endpoint = '$apiURL/users/login';
  final CustomHttpClient httpClient = CustomHttpClient();

  Future<LoginModel> login(String email, String password) async {
    
    final body = {
      'email': email,
      'password': password,
    };

    try {
      final response = await httpClient.post(endpoint, body);

      if (response.containsKey('error')) {
        throw Exception(response['error']);
      }

      return LoginModel.fromJson(response);
    } on SocketException {
      throw Exception('No internet connection');
    } catch (e) {
      rethrow;
    }
  }
}