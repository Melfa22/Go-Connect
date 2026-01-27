import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_sizes.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        side: const BorderSide(color: Colors.redAccent),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        ),
      ),
      onPressed: () {},
      icon: const Icon(Icons.logout, color: Colors.redAccent),
      label: const Text("Log Out", style: TextStyle(color: Colors.redAccent)),
    );
  }
}
