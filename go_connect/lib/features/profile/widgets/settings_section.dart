import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'package:go_connect/features/event_gallery/view/event_gallery_screen.dart';
import 'package:go_connect/features/profile/widgets/settings_tile.dart';

class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:  [
        Text("Settings", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        SizedBox(height: AppSizes.md),

        SettingsTile(icon: Icons.person_outline,
         title: "Edit Profile",onTap: () {
          
        },),
        SettingsTile(
  icon: Icons.photo_library_outlined,
  title: "Event Gallery",
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EventGalleryScreen()),
    );
  },
),

        SettingsTile(icon: Icons.notifications_none, title: "Notifications",onTap: () {
          
        },),
        SettingsTile(icon: Icons.security_outlined, title: "Privacy & Safety",onTap: () {
          
        },),
        SettingsTile(icon: Icons.help_outline, title: "Help & Support",onTap: () {
          
        },),
      ],
    );
  }
}
