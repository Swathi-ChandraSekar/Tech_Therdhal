import 'package:flutter/material.dart';
import 'political_knowledge_screen.dart';
import 'map_location_screen.dart';
import 'online_polling_screen.dart';
import 'issue_reporting_screen.dart';
import 'profile_settings_screen.dart';

class CitizenDashboardScreen extends StatelessWidget {
  const CitizenDashboardScreen({super.key});

  // 🌈 Tech Therdal Official Logo Colors
  static const Color ttBlue   = Color(0xFF1E4ED8); // Main Icon
  static const Color ttOrange = Color(0xFFF59E0B); // Highlight / CTA
  static const Color ttGreen  = Color(0xFF16A34A); // Success / Location
  static const Color ttWhite  = Color(0xFFFFFFFF); // Main Text

  // 🖤 Dark neutrals for elegance
  static const Color darkBg   = Color(0xFF0F172A); // App background
  static const Color cardBg   = Color(0xFF1E293B); // Card background
  static const Color textSoft = Color(0xFFE5E7EB); // Secondary text

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: darkBg,
        title: const Text(
          "Citizen Dashboard",
          style: TextStyle(
            color: ttWhite,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        iconTheme: const IconThemeData(color: ttWhite),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          children: [
            dashboardCard(
              icon: Icons.newspaper,
              title: "Political Knowledge",
              subtitle: "AI News Centre",
              iconColor: ttBlue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PoliticalKnowledgeScreen(),
                  ),
                );
              },
            ),
            dashboardCard(
              icon: Icons.location_on,
              title: "Location",
              subtitle: "Select constituency",
              iconColor: ttGreen,
              onTap: () {},
            ),
            dashboardCard(
              icon: Icons.map,
              title: "Map",
              subtitle: "Ward-wise insights",
              iconColor: ttBlue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MapLocationScreen(),
                  ),
                );
              },
            ),
            dashboardCard(
              icon: Icons.how_to_vote,
              title: "Online Polling",
              subtitle: "Vote & view results",
              iconColor: ttOrange,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const OnlinePollingScreen(),
                  ),
                );
              },
            ),
            dashboardCard(
              icon: Icons.report_problem,
              title: "Issue Reporting",
              subtitle: "Report local problems",
              iconColor: ttGreen,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const IssueReportingScreen(),
                  ),
                );
              },
            ),
            dashboardCard(
              icon: Icons.settings,
              title: "Profile & Settings",
              subtitle: "Account & preferences",
              iconColor: ttBlue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfileSettingsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: iconColor.withOpacity(0.15),
              ),
              child: Icon(
                icon,
                size: 36,
                color: iconColor,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: ttWhite,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: textSoft,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
