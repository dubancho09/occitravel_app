
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class LoginFormProvider with ChangeNotifier {
  final loginFormKey = GlobalKey<FormBuilderState>();
  bool isLoading = false;

  void submitForm(){
    final currentState = loginFormKey.currentState;
    if(currentState?.saveAndValidate() ?? false){
      isLoading = true;
      notifyListeners();

      final values = currentState!.value;

      print(values);
      isLoading = false;
      notifyListeners();
    }else{
      print('Error de validaciones');
    }
    //LLamar el servicion de login
  }
}