import 'package:flutter/material.dart';
import 'auth_input_field.dart';

class AgeInput extends StatelessWidget {
  final TextEditingController controller;

  const AgeInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AuthInputField(
      hint: "Age",
      icon: Icons.cake_outlined,
      controller: controller,
      keyboardType: TextInputType.number,
    );
  }
}
