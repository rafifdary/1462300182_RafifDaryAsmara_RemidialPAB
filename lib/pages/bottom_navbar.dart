import 'package:flutter/material.dart';

import 'home_page.dart';
import 'favorite_page.dart';
import 'notification_page.dart';
import 'profile_page.dart';

class BottomNavbarPage extends StatefulWidget {
  const BottomNavbarPage({super.key});

  @override
  State<BottomNavbarPage> createState() => _BottomNavbarPageState();
}

class _BottomNavbarPageState extends State<BottomNavbarPage> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    const HomePage(),
    const FavoritePage(),
    const NotificationPage(),
    const ProfilePage(),
  ];

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: pages[selectedIndex],

      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 18),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(25),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),

          child: BottomNavigationBar(
            currentIndex: selectedIndex,

            onTap: onItemTapped,

            backgroundColor: Colors.white,

            selectedItemColor: const Color(0xFF7C83FD),

            unselectedItemColor: const Color(0xFF94A3B8),

            type: BottomNavigationBarType.fixed,

            elevation: 0,

            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),

            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
                label: "Home",
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.favorite_rounded),
                label: "Favorite",
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.notifications_rounded),
                label: "Notification",
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.person_rounded),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
