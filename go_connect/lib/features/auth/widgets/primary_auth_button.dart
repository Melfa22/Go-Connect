import 'package:flutter/material.dart';
import 'auth_input_field.dart';

class PrimaryAuthField extends StatelessWidget {
  final bool isEmail;
  final TextEditingController controller;
  final VoidCallback onToggle;

  const PrimaryAuthField({
    super.key,
    required this.isEmail,
    required this.controller,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        AuthInputField(
          hint: isEmail ? "Email address" : "Phone number",
          icon: isEmail ? Icons.email_outlined : Icons.phone_outlined,
          controller: controller,
          keyboardType:
              isEmail ? TextInputType.emailAddress : TextInputType.phone,
          validator: (v) {
  if (v == null || v.isEmpty) return "Required";

  if (isEmail) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(v)) return "Invalid email";
  } else {
    final phoneRegex = RegExp(r'^[0-9]{10}$');
    if (!phoneRegex.hasMatch(v)) return "Invalid phone number";
  }

  return null;
},

        ),
        TextButton(
          onPressed: onToggle,
          child: Text(
            isEmail ? "Use phone instead" : "Use email instead",
          ),
        )
      ],
    );
  }
}
