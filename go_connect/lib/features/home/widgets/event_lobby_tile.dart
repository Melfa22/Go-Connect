import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'package:go_connect/features/home/home_routes.dart';

class EventLobbyTile
    extends
        StatelessWidget {
  final String title;
  final String category;
  final String description;
  final String time;
  final String location;
  final List<
    String
  >
  participants;
  final VoidCallback onTap;

  const EventLobbyTile({
    super.key,
    required this.title,
    required this.category,
    required this.description,
    required this.time,
    required this.location,
    required this.participants,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return InkWell(
      onTap: (){ HomeRoutes.goToLobby(
    context,
    title: title,
    category: category,
    description: description,
    time: time,
    location: location,
    participants: participants,
  );},
      child: Container(
        margin: const EdgeInsets.only(
          bottom: AppSizes.md,
        ),
        padding: const EdgeInsets.all(
          AppSizes.md,
        ),
        decoration: BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.circular(
            AppSizes.radiusLg,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 10,
              offset: const Offset(
                0,
                4,
              ),
            ),
          ],
        ),
        child: Row(
          children: [
            // LEFT: Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.toUpperCase(),
                    style:
                        Theme.of(
                          context,
                        ).textTheme.labelSmall?.copyWith(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  Text(
                    title,
                    style:
                        Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 14,
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      Text(
                        time,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall,
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      const Icon(
                        Icons.location_on,
                        size: 14,
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      Expanded(
                        child: Text(
                          location,
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(
              width: 12,
            ),

            // RIGHT: Participants
            _ParticipantsStack(
              users: participants,
            ),
          ],
        ),
      ),
    );
  }
}

class _ParticipantsStack
    extends
        StatelessWidget {
  final List<
    String
  >
  users;

  const _ParticipantsStack({
    required this.users,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final displayUsers = users
        .take(
          4,
        )
        .toList();
    final extraCount =
        users.length -
        displayUsers.length;

    return SizedBox(
      width: 90,
      height: 40,
      child: Stack(
        children: [
          for (
            int i = 0;
            i <
                displayUsers.length;
            i++
          )
            Positioned(
              left:
                  i *
                  22,
              child: CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(
                  displayUsers[i],
                ),
              ),
            ),
          if (extraCount >
              0)
            Positioned(
              left:
                  displayUsers.length *
                  22,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.blueAccent,
                child: Text(
                  "+$extraCount",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
