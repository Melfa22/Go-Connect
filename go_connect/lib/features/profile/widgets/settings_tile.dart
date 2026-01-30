import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap; // ✅ store callback

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap, // ✅ receive callback
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        boxShadow: [
          BoxShadow(
            color: AppColors.limePrimary.withValues(alpha:  0.08),
            blurRadius: 10,
          )
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.limePrimary),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.chevron_right, color: Colors.white38),
        onTap: onTap, // ✅ THIS WAS THE MAIN ISSUE
      ),
    );
  }
}
