import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'package:go_connect/core/widgets/search_bar.dart';
import 'package:go_connect/features/home/bloc/home_state.dart';
import 'package:go_connect/features/home/home_routes.dart';
import 'package:go_connect/features/home/widgets/event_lobby_tile.dart';
import 'package:go_connect/features/home/widgets/home_header.dart';
import 'package:go_connect/features/home/widgets/interest_filter_chip.dart';
import 'package:go_connect/features/home/widgets/user_status_card.dart';

class HomeScreen
    extends
        StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<
    HomeScreen
  >
  createState() => _HomeScreenState();
}

class _HomeScreenState
    extends
        State<
          HomeScreen
        > {
  // ✅ State variables
  String selectedInterest = "All";

  final List<
    String
  >
  interests = [
    " All ",
    "Cycling",
    "Trekking",
    "Fitness",
    "Study",
    "Travel",
  ];
  // final demoUsers = [
  //   "https://i.pravatar.cc/150?img=1",
  //   "https://i.pravatar.cc/150?img=2",
  //   "https://i.pravatar.cc/150?img=3",
  //   "https://i.pravatar.cc/150?img=4",
  //   "https://i.pravatar.cc/150?img=5",
  //   "https://i.pravatar.cc/150?img=6",
  // ];

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(
            8.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               SizedBox(
                height: AppSizes.md,
              ),

              HomeHeader(
                userName: "Alex Chen",
                onNotificationTap: () {
                  debugPrint(
                    "Notifications tapped",
                  );
                },
              ),

               SizedBox(
                height:AppSizes.md
              ),

              const UserStatsCard(
                hosted: 12,
                joined: 31,
                interests: 6,
              ),

               SizedBox(
                height: AppSizes.md,
              ),

              const AppSearchBar(),

               SizedBox(
                height: AppSizes.md,
              ),

              InterestFilterChips(
                interests: interests,
                selectedInterest: selectedInterest,
                onSelected:
                    (
                      value,
                    ) {
                      setState(
                        () {
                          selectedInterest = value;
                        },
                      );
                    },
              ),
               SizedBox(
                height: AppSizes.md,
              ),

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                  ),
                  itemCount: demoEvents.length,
                  itemBuilder:
                      (
                        context,
                        index,
                      ) {
                        final event = demoEvents[index];

                        return EventLobbyTile(
                          onTap: () {
                            HomeRoutes.goToLobby(
                              context,
                              title: event["title"],
                              category: event["category"],
                              description: event["description"],
                              time: event["time"],
                              location: event["location"],
                              participants: event["participants"],
                            );
                          },
                          title: event["title"],
                          category: event["category"],
                          description: event["description"],
                          time: event["time"],
                          location: event["location"],
                          participants: event["participants"],
                        );
                      },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(
          bottom: 70,
        ),
        child: FloatingActionButton(
          child: Icon(
            Icons.add_circle_outlined,
          ),
          shape: CircleBorder(),
          onPressed: () {
            HomeRoutes.goToCreateLobby(
              context,
            );
          },
        ),
      ),
    );
  }
}
