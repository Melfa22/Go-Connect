import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';

class SocialLoginButton extends StatelessWidget {
  final IconData icon;

  const SocialLoginButton({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {},
      child: Container(
        height: 56,
        width: 72,
        decoration: BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white10),
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}
