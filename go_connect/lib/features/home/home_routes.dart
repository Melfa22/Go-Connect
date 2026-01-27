import 'package:flutter/material.dart';
import 'package:go_connect/features/create_new_lobby.dart/view/new_lobby.dart';
import 'package:go_connect/features/lobby/view/lobby_screen.dart';

class HomeRoutes {

  // ✅ Home → Lobby (FULL DATA PASS)
  static void goToLobby(
    BuildContext context, {
    required String title,
    required String category,
    required String description,
    required String time,
    required String location,
    required List<String> participants,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LobbyScreen(
          title: title,
          category: category,
          description: description,
          time: time,
          location: location,
          participants: participants,
        ),
      ),
    );
  }
  static void goToCreateLobby(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => NewLobby(),
    ),
  );
}

  

  // Home → Notifications
  static void goToNotifications(BuildContext context) {}

  // Home → Friends
  static void goToFriends(BuildContext context) {}

  // Home → Settings
  static void goToSettings(BuildContext context) {}

  // Bottom nav switching
  static void changeTab(int index) {}
}
