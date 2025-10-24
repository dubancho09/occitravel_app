
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:occi_travel_app/models/auth/login_model.dart';
import 'package:occi_travel_app/services/auth/login_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated }

class LoginFormProvider with ChangeNotifier {

  final loginFormKey = GlobalKey<FormBuilderState>();
  bool isLoading = false;
  LoginModel? _loginModel;
  final loginService = LoginService();
  String? _token;
  AuthStatus _authStatus = AuthStatus.initial;

  String? get token => _token;
  String? get fullName => _loginModel?.user.fullName;
  bool get isLoggedIn => _loginModel != null;
  AuthStatus get authStatus => _authStatus;

  Future<void> submitForm() async {

    final currentState = loginFormKey.currentState;
    if(currentState?.saveAndValidate() ?? false){
      isLoading = true;
      notifyListeners();

      final values = currentState!.value;

      final email = values['email'];
      final password = values['password'];

      try {
        final loginResponse = await loginService.login(email, password);
        _loginModel = loginResponse;
        _token = loginResponse.token;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', _token!);

        _authStatus = AuthStatus.authenticated;

      } catch (e) {
        print('Error en el login: $e');
        _authStatus = AuthStatus.unauthenticated;
        rethrow;
      } finally {
        isLoading = false;
        notifyListeners();
      }
      
    }else{
      print('Error de validaciones');
    }
   
  }

  Future<void> logout() async {
    _loginModel = null;
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    notifyListeners();
  }

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
    notifyListeners();
  }
}