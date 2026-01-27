import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';

class EventDescriptionInput extends StatelessWidget {
  final TextEditingController controller;

  const EventDescriptionInput({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          "Event description",
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Colors.white70,
                fontWeight: FontWeight.w500,
              ),
        ),

        const SizedBox(height: AppSizes.sm),

        // Input field
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
            boxShadow: [
              BoxShadow(
                // color: AppColors.limePrimary.withOpacity(0.15),
                // blurRadius: 14,
                // spreadRadius: 1,
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            maxLines: 4,
            minLines: 3,
            style: const TextStyle(color: Colors.white),
            cursorColor: AppColors.limePrimary,
            decoration: InputDecoration(
              hintText: "Describe your event, plan, or purpose...",
              hintStyle: const TextStyle(color: Colors.white38),

              filled: true,
              fillColor: AppColors.surfaceDark,

              contentPadding: const EdgeInsets.all(AppSizes.lg),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                borderSide: BorderSide(
                  color: const Color.fromARGB(118, 255, 255, 255),
                ),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                borderSide: const BorderSide(
                  color: AppColors.limePrimary,
                  width: 1.6,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
