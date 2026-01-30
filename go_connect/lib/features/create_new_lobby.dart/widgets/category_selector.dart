import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';

class CategorySelector extends StatelessWidget {
  final List<String> categories;
  final String? selectedCategory;
  final Function(String) onSelected;

  const CategorySelector({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Row(
          children: [
            Text(
              "Select category",
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(width: 6),
            const Text(
              "*",
              style: TextStyle(color: Colors.redAccent),
            )
          ],
        ),

        const SizedBox(height: AppSizes.sm),

        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 2),
            itemCount: categories.length,
            separatorBuilder: (_, __) =>
                const SizedBox(width: AppSizes.sm),
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = category == selectedCategory;

              return GestureDetector(
                onTap: () => onSelected(category),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.lg,
                    vertical: AppSizes.sm,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.limePrimary.withValues(alpha:  0.15)
                        : AppColors.surfaceDark,
                    borderRadius:
                        BorderRadius.circular(AppSizes.radiusLg),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.limePrimary
                          : Colors.white.withValues(alpha:  0.08),
                      width: isSelected ? 1.4 : 1,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.limePrimary.withValues(alpha:  0.35),
                              blurRadius: 12,
                              spreadRadius: 1,
                            )
                          ]
                        : [],
                  ),
                  child: Center(
                    child: Text(
                      category,
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(
                            color: isSelected
                                ? AppColors.limePrimary
                                : Colors.white70,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        if (selectedCategory == null)
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Text(
              "Please select a category",
              style: TextStyle(
                color: Colors.redAccent,
                fontSize: 12,
              ),
            ),
          )
      ],
    );
  }
}
