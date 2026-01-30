import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'auth_input_field.dart';

class LoginCard extends StatelessWidget {
  LoginCard({super.key});

  final TextEditingController _authController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        boxShadow: [
          BoxShadow(
            color: AppColors.limePrimary.withValues(alpha:  0.08),
            blurRadius: 20,
          )
        ],
      ),
      child: Column(
        children: [
          AuthInputField(
            hint: "Email / Phone",
            icon: Icons.alternate_email_rounded,
            controller: _authController,
            validator: (v) =>
                v == null || v.isEmpty ? "Required field" : null,
          ),

          const SizedBox(height: AppSizes.md),

          AuthInputField(
            hint: "Password",
            icon: Icons.lock_outline_rounded,
            obscure: true,
            controller: _passwordController,
            validator: (v) =>
                v == null || v.isEmpty ? "Password required" : null,
          ),

          const SizedBox(height: AppSizes.lg),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.limePrimary,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                ),
              ),
              child: const Text(
                "Login",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
          ),

          const SizedBox(height: AppSizes.md),

          TextButton(
            onPressed: () {},
            child: const Text(
              "Forgot password?",
              style: TextStyle(color: Colors.white54),
            ),
          ),
        ],
      ),
    );
  }
}
