import 'package:flutter/material.dart';
import 'features/matches/screens/match_schedule_screen.dart';
import 'features/club/profile_screen.dart';
import 'features/club/achievement_screen.dart';
import 'features/club/media_screen.dart';
import 'features/club/player_screen.dart';
import 'features/staff/screens/staff_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    ProfileScreen(),
    MatchScheduleScreen(),
    PlayerScreen(),
    StaffScreen(),
    AchievementScreen(),
    MediaScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFF1E3A8A),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Profil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Jadwal',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Pemain'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Staf'),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: 'Prestasi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'Media',
          ),
        ],
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
