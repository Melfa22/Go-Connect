import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'package:go_connect/features/auth/widgets/auth_tile.dart'; 
import 'package:go_connect/features/auth/widgets/auth_background.dart';
import 'package:go_connect/features/auth/widgets/auth_footer.dart';
import 'package:go_connect/features/auth/widgets/login_card.dart';
import 'package:go_connect/features/auth/widgets/social_login_row.dart';
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          const AuthBackground(),

          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: ConstrainedBox(
                    constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSizes.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: AppSizes.xl),

                            const AuthTitle(
                              title: "Welcome Back 👋",
                              subtitle: "Login to continue connecting",
                            ),

                            const SizedBox(height: AppSizes.xxl),

                             LoginCard(),

                            const SizedBox(height: AppSizes.xl),

                            const SocialLoginRow(),

                            const Spacer(),

                            AuthFooter(
                              text: "Don’t have an account? ",
                              actionText: "Sign up",
                              onTap: () {},
                            ),

                            const SizedBox(height: AppSizes.lg),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
