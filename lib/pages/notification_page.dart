import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        "title": "Welcome to SpaceNews Core",
        "time": "Just Now",
        "icon": Icons.rocket_launch_rounded,
      },
      {
        "title": "New SpaceX article available",
        "time": "10 Minutes Ago",
        "icon": Icons.public_rounded,
      },
      {
        "title": "NASA released a new report",
        "time": "25 Minutes Ago",
        "icon": Icons.science_rounded,
      },
      {
        "title": "Favorite feature is active",
        "time": "1 Hour Ago",
        "icon": Icons.favorite_rounded,
      },
      {
        "title": "Profile successfully synced",
        "time": "2 Hours Ago",
        "icon": Icons.person_rounded,
      },
      {
        "title": "Latest international news updated",
        "time": "Today",
        "icon": Icons.newspaper_rounded,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: Stack(
                alignment: Alignment.center,

                children: [
                  const Center(
                    child: Text(
                      "Notifications",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),

                  Align(
                    alignment: Alignment.centerRight,

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFFEEF2FF),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        "${notifications.length}",
                        style: const TextStyle(
                          color: Color(0xFF7C83FD),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),

                itemCount: notifications.length,

                itemBuilder: (context, index) {
                  final item = notifications[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),

                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(24),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Container(
                          width: 56,
                          height: 56,

                          decoration: BoxDecoration(
                            color: const Color(0xFFEEF2FF),
                            borderRadius: BorderRadius.circular(18),
                          ),

                          child: Icon(
                            item["icon"] as IconData,
                            color: const Color(0xFF7C83FD),
                            size: 28,
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                item["title"] as String,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0F172A),
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                item["time"] as String,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          width: 10,
                          height: 10,

                          decoration: const BoxDecoration(
                            color: Color(0xFF7C83FD),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
