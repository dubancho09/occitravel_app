import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:occi_travel_app/presentation/providers/auth/login_form_provider.dart';
import 'package:occi_travel_app/presentation/widgets/custom_button.dart';
import 'package:occi_travel_app/presentation/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formProvider = context.watch<LoginFormProvider>();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: FormBuilder(
          key: formProvider.formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/ruta.png', height: 80,),
              const SizedBox(height: 40,),
              ValidatorTextField(
                name: 'email',
                labelText: 'Correo electrónico',
                validators: [
                  FormBuilderValidators.required(errorText: 'Este campo es obligatorio'),
                  FormBuilderValidators.email(errorText: 'Ingrese un correo válido'),
                ],
              ),
              const SizedBox(height: 20),
              ValidatorTextField(
                name: 'password',
                labelText: 'Contraseña',
                obscureText: true,
                validators: [
                  FormBuilderValidators.required(errorText: 'Este campo es obligatorio'),
                  FormBuilderValidators.minLength(6, errorText: 'La contraseña debe tener al menos 6 caracteres'),
                ],
              ),
              SizedBox(height: 20),
              CustomButton(
                width: double.infinity,
                onPressed: formProvider.isLoading ? null : formProvider.submitForm,
                text: 'Iniciar sesión',
              ),
              SizedBox(height: 20),
              GestureDetector(
                child: Text('¿No tines una cuenta? Regístrate aquí!',
                style: TextStyle(color: Colors.blue),
                
                ),
                onTap: () {
                  context.push('/register');
                },
              ),
                
            ],
          ),
        ),
      ),
    );
  }
}

class ValidatorTextField extends StatelessWidget {
  final String name;
  final String labelText;
  final List<String? Function(String?)> validators;
  final bool obscureText;
  const ValidatorTextField({
    super.key,
    required this.name,
    required this.labelText,
    required this.validators,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return FormBuilderTextField(
      name: name,
      obscureText: obscureText,
      decoration:  InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder()
      ),
      validator: FormBuilderValidators.compose(validators),
    );
  }
}



