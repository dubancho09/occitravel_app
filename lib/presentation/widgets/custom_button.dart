import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final double width;
  final void Function()? onPressed;
  final String text;
  const CustomButton({
    super.key,
    this.width = 100,
    required this.onPressed,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        child:  Text(text),
      ),
    );
  }
}