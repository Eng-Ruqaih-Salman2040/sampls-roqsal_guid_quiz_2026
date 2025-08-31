import 'package:flutter/material.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/user.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/presentation/dashboard/home_screen.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/presentation/profile/profile_screen.dart';
// import 'package:quizapp/data/model/user.dart';
// import 'package:quizapp/presentation/dashboard/home_screen.dart';
// import 'package:quizapp/presentation/profile/profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  final UserModel user;
  
  DashboardScreen({required this.user});
  
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = [
    HomeScreen(),
    Placeholder(), // Leaderboard screen
    Placeholder(), // Achievements screen
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quiz Dashboard')),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.leaderboard), label: 'Leaderboard'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Achievements'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}