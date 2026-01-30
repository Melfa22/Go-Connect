import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';

class InterestFilterChips extends StatelessWidget {
  final List<String> interests;
  final String selectedInterest;
  final Function(String) onSelected;

  const InterestFilterChips({
    super.key,
    required this.interests,
    required this.selectedInterest,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
        scrollDirection: Axis.horizontal,
        itemCount: interests.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
        itemBuilder: (context, index) {
          final interest = interests[index];
          final isSelected = interest == selectedInterest;

          return GestureDetector(
            onTap: () => onSelected(interest),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.md,
                vertical: AppSizes.sm,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.limePrimary.withValues(alpha:  0.15)
                    : AppColors.surfaceDark,
                borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                border: Border.all(
                  color: isSelected
                      ? AppColors.limePrimary
                      : Colors.transparent,
                ),
              ),
              child: Center(
                child: Text(
                  interest,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isSelected
                            ? AppColors.limePrimary
                            : AppColors.textSecondary,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
