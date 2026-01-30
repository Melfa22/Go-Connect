import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';

class EventDateTimeLocationRow extends StatelessWidget {
  final DateTime? selectedDate;
  final TimeOfDay? selectedTime;
  final String location;

  final VoidCallback onPickDate;
  final VoidCallback onPickTime;
  final VoidCallback onPickLocation;

  const EventDateTimeLocationRow({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.location,
    required this.onPickDate,
    required this.onPickTime,
    required this.onPickLocation,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // 📅 DATE
        Expanded(
          child: _InfoTile(
            icon: Icons.calendar_month_rounded,
            iconColor: Colors.blueAccent,
            label: selectedDate == null
                ? "Date"
                : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
            onTap: onPickDate,
          ),
        ),

        const SizedBox(width: AppSizes.sm),

        // ⏰ TIME
        Expanded(
          child: _InfoTile(
            icon: Icons.access_time_rounded,
            iconColor: Colors.amberAccent,
            label: selectedTime == null
                ? "Time"
                : selectedTime!.format(context),
            onTap: onPickTime,
          ),
        ),

        const SizedBox(width: AppSizes.sm),

        // 📍 LOCATION
        Expanded(
          child: _InfoTile(
            icon: Icons.location_on_rounded,
            iconColor: Colors.redAccent,
            label: location.isEmpty ? "Location" : location,
            onTap: onPickLocation,
          ),
        ),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color iconColor;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSizes.lg,
          horizontal: AppSizes.md,
        ),
        decoration: BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          boxShadow: [
            BoxShadow(
              color: iconColor.withValues(alpha: 0.18), // glow
              blurRadius: 14,
              spreadRadius: 1,
            ),
          ],
          border: Border.all(
            color: Colors.white.withValues(alpha:  0.06),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: iconColor, size: 24),
            const SizedBox(height: AppSizes.sm),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
