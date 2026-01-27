import 'package:flutter/material.dart';
import 'package:go_connect/features/home/view/home_screen.dart';
import 'package:go_connect/features/main_navigation/widgets/bottom_nav_bar.dart';
import 'package:go_connect/features/profile/view/profile_screen.dart';
// import your other screens when ready
// import 'package:go_connect/features/map/view/map_screen.dart';
// import 'package:go_connect/features/lobby/view/lobby_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  // ✅ MUST match BottomNavBar items count
  late final List<Widget> _pages = [
    const HomeScreen(),        // Home
    const HomeScreen(),        // Lobbies (temporary)
    const ProfileScreen(),     // Profile ✅
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}
