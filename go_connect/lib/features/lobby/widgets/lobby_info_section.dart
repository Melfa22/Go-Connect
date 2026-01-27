import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'lobby_event_card.dart';

class LobbyInfoSection extends StatelessWidget {
  final String title;
  final String description;
  final String eventName;
  final String date;
  final String time;
  final String location;

  const LobbyInfoSection({
    super.key,
    required this.title,
    required this.description,
    required this.eventName,
    required this.date,
    required this.time,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
          ),
          const SizedBox(height: AppSizes.sm),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white70,
                ),
          ),
          const SizedBox(height: AppSizes.lg),
          LobbyEventCard(
            eventName: eventName,
            date: date,
            time: time,
            location: location,
          ),
        ],
      ),
    );
  }
}
