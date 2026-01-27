import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';

class InterestSelector extends StatelessWidget {
  final List<String> selected;
  final Function(String) onTap;

  const InterestSelector({
    super.key,
    required this.selected,
    required this.onTap,
  });

  static const interests = [
    "AI",
    "Music",
    "Sports",
    "Coding",
    "Startups",
    "Movies",
    "Fitness",
    "Travel",
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      children: interests.map((item) {
        final active = selected.contains(item);

        return FilterChip(
          label: Text(item),
          selected: active,
          onSelected: (_) => onTap(item),
          selectedColor: AppColors.limePrimary,
          backgroundColor: AppColors.backgroundDark,
          labelStyle: TextStyle(
            color: active ? Colors.black : Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        );
      }).toList(),
    );
  }
}
