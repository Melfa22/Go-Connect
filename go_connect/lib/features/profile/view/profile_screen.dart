import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'package:go_connect/features/profile/widgets/interest_chip_selection.dart';

import 'package:go_connect/features/profile/widgets/logout_button.dart';
import 'package:go_connect/features/profile/widgets/profile_header.dart';
import 'package:go_connect/features/profile/widgets/profile_stats_card.dart';
import 'package:go_connect/features/profile/widgets/settings_section.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              ProfileHeader(
                userName: "Alex Chen",
                location: "San Francisco, CA",
              ),

              SizedBox(height: AppSizes.lg),

              ProfileStatsCard(
                hosted: 8,
                joined: 24,
                photos: 0,
              ),

              SizedBox(height: AppSizes.xl),

              InterestChipsSection(
                interests: ["Cycling", "Trekking", "Photography"],
              ),

              SizedBox(height: AppSizes.xl),

              SettingsSection(),

              SizedBox(height: AppSizes.xl),

              LogoutButton(),
            ],
          ),
        ),
      ),
    );
  }
}
