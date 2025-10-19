import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class LoginFormProvider with ChangeNotifier {
  final formKey = GlobalKey<FormBuilderState>();
  bool isLoading = false;

  void submitForm() {
    final currentState = formKey.currentState;
    if (currentState?.saveAndValidate() ?? false) {
      isLoading = true;
      notifyListeners();

      final values = currentState!.value;
      print('Datos válidos: $values');

      
      Future.delayed(const Duration(seconds: 2), () {
        isLoading = false;
        notifyListeners();
      });
    } else {
      print('Errores en el formulario');
    }
  }
}
