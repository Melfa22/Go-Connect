import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';

class InterestChipsSection extends StatelessWidget {
  final List<String> interests;

  const InterestChipsSection({
    super.key,
    required this.interests,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Interests",
            style: Theme.of(context).textTheme.titleMedium),

        const SizedBox(height: AppSizes.md),

        Wrap(
          spacing: AppSizes.sm,
          runSpacing: AppSizes.sm,
          children: interests.map((interest) {
            return Chip(
              label: Text(interest),
              backgroundColor: Colors.transparent,
              side: const BorderSide(color: AppColors.limePrimary),
              labelStyle: const TextStyle(color: AppColors.limePrimary),
            );
          }).toList(),
        ),
      ],
    );
  }
}
