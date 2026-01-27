import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';

class ProfileHeader extends StatelessWidget {
  final String userName;
  final String location;

  const ProfileHeader({
    super.key,
    required this.userName,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 38,
          backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=11"),
        ),

        const SizedBox(height: AppSizes.md),

        Text(
          userName,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),

        const SizedBox(height: AppSizes.xs),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on_rounded,
                size: 16, color: Colors.white54),
            const SizedBox(width: 4),
            Text(
              location,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white60,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
