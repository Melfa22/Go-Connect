import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'package:go_connect/features/lobby/widgets/confirm_dialog.dart';
import 'package:go_connect/features/main_navigation/view/main_navigation_bar.dart';

class LobbyMoreSheet extends StatelessWidget {
  final BuildContext rootContext; // ✅ SAFE CONTEXT

  const LobbyMoreSheet({
    super.key,
    required this.rootContext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: const BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _handle(),
          const SizedBox(height: 20),

          _tile(
            context,
            icon: Icons.share_rounded,
            title: "Share lobby",
            onTap: () {},
          ),

          _tile(
            context,
            icon: Icons.report_gmailerrorred_rounded,
            title: "Report",
            danger: true,
            onTap: () {},
          ),

          _tile(
            context,
            icon: Icons.logout_rounded,
            title: "Leave lobby",
            danger: true,
            onTap: () async {
              final confirmed = await showConfirmDialog(
                context: context,
                title: "Leave lobby?",
                message: "Are you sure you want to leave this lobby?",
                confirmText: "Leave",
                danger: true,
              );

              if (confirmed == true) {
                // ✅ close dialog
                Navigator.of(context).pop();

                // ✅ close bottom sheet
                Navigator.of(context).pop();

                // ✅ navigate using SAFE screen context
                Navigator.of(rootContext).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _handle() {
    return Container(
      width: 50,
      height: 5,
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget _tile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool danger = false,
  }) {
    return ListTile(
      onTap: onTap, // ❌ removed extra pop here
      leading: Icon(
        icon,
        color: danger ? Colors.redAccent : AppColors.limePrimary,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: danger ? Colors.redAccent : Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
