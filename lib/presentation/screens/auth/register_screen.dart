import 'package:flutter/material.dart';
import 'package:occi_travel_app/presentation/widgets/custom_button.dart';
import 'package:occi_travel_app/presentation/widgets/custom_text_field.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text('Crea una cuenta en OcciTravel', style: TextStyle(fontWeight: FontWeight.bold),),
              SizedBox(height: 50,),
              CustomTextField(
                labelText: 'Nombre completo',
              ),
              const SizedBox(height: 20),
              CustomTextField(
                labelText: 'Correo electrónico',
              ),
              const SizedBox(height: 20),
              CustomTextField(
                labelText: 'Contraseña',
                obscureText: true,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                labelText: 'Confirmar contraseña',
                obscureText: true,
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  
                  Expanded(
                    child: Text('¿Eres una empresa?'),
                  ),
                  Checkbox(value: false, onChanged: (value) {}),
                ],
              ),
              SizedBox(height: 50),
              CustomButton(
                width: double.infinity,
                onPressed: () {
                  
                },
                text: 'Iniciar sesión!!',
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}