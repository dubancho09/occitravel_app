import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:occi_travel_app/presentation/widgets/custom_button.dart';
import 'package:occi_travel_app/presentation/widgets/custom_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/ruta.png', height: 80,),
            const SizedBox(height: 40,),
            CustomTextField(
              labelText: 'Correo Electrónico',
            ),
            const SizedBox(height: 20),
            CustomTextField(
              labelText: 'Contraseña',
              obscureText: true,
            ),
            SizedBox(height: 20),
            CustomButton(
              width: double.infinity,
              onPressed: () {
                context.push('/home');
              },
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
    );
  }
}



