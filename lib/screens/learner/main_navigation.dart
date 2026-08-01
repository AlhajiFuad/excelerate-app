import 'package:flutter/material.dart';

import 'package:excelerate/screens/learner/home.dart';
import 'available_internships_screen.dart';
import '../../widgets/app_bottom_nav_bar.dart';
import 'package:excelerate/screens/learner/feedback_screen.dart';
import 'profile_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  AppNavTab _selectedTab = AppNavTab.home;

  Widget _getPage() {
    switch (_selectedTab) {
      case AppNavTab.home:
        return HomeScreen(
          onExploreInternshipsTap: () {
            setState(() {
              _selectedTab = AppNavTab.internships;
            });
          },
          onProfileTap: () {
            setState(() {
              _selectedTab = AppNavTab.profile;
            });
          },
        );

      case AppNavTab.internships:
        return const AvailableInternshipsScreen();

      case AppNavTab.feedback:
        return const FeedbackScreen(); // or Placeholder()

      case AppNavTab.profile:
        return const ProfileScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getPage(),

      bottomNavigationBar: AppBottomNavBar(
        selected: _selectedTab,
        onTabSelected: (tab) {
          setState(() {
            _selectedTab = tab;
          });
        },
      ),
    );
  }
}