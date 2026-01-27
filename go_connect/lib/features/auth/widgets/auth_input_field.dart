import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';

class AuthInputField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool obscure;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  const AuthInputField({
    super.key,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.controller,
    this.validator,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: const TextStyle(color: Colors.white),

      validator: validator,

      decoration: InputDecoration(
        errorStyle: const TextStyle(color: Colors.redAccent),
        hintText: hint,
        prefixIcon: Icon(icon, color: AppColors.limePrimary),
        filled: true,
        fillColor: AppColors.backgroundDark,
        hintStyle: const TextStyle(color: Colors.white38),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
