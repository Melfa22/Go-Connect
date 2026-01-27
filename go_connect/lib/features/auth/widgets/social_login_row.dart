import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'social_login_button.dart';

class SocialLoginRow extends StatelessWidget {
  const SocialLoginRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: const [
            Expanded(child: Divider(color: Colors.white12)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.sm),
              child: Text("or continue with",
                  style: TextStyle(color: Colors.white38)),
            ),
            Expanded(child: Divider(color: Colors.white12)),
          ],
        ),
        const SizedBox(height: AppSizes.lg),
        SocialLoginButton(icon: Icons.g_mobiledata_rounded),
       
      ],
    );
  }
}
