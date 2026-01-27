import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';

class GenderSelector extends StatelessWidget {
  final String selected;
  final Function(String) onChanged;

  const GenderSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final options = ["Male", "Female", "Transgender"];

    return Wrap(
      spacing: 10,
      children: options.map((sex) {
        final isActive = selected == sex;

        return ChoiceChip(
          label: Text(sex),
          selected: isActive,
          onSelected: (_) => onChanged(sex),
          selectedColor: AppColors.limePrimary,
          backgroundColor: AppColors.backgroundDark,
          labelStyle: TextStyle(
            color: isActive ? Colors.black : Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        );
      }).toList(),
    );
  }
}
