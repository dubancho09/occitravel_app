import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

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