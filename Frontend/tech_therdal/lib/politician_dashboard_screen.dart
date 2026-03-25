import 'package:flutter/material.dart';
import 'party_selection_screen.dart';
import 'basic_party_comparison_screen.dart';
import 'basic_area_votes_screen.dart';
import 'politician_profile_settings_screen.dart';
import '../screens/issue_overview_screen.dart';
import '../screens/politician_poll_viewer_screen.dart';
import '../screens/analytics_reports_screen.dart';

class PoliticianDashboardScreen extends StatelessWidget {
  final bool isPremium; // kept for compatibility (not used)

  const PoliticianDashboardScreen({super.key, this.isPremium = false});

  // 🌈 Tech Therdal Official Logo Colors
  static const Color ttBlue   = Color(0xFF1E4ED8);
  static const Color ttOrange = Color(0xFFF59E0B);
  static const Color ttGreen  = Color(0xFF16A34A);
  static const Color ttWhite  = Color(0xFFFFFFFF);

  // 🖤 Dark theme neutrals
  static const Color darkBg   = Color(0xFF0F172A);
  static const Color cardBg   = Color(0xFF1E293B);
  static const Color textSoft = Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        backgroundColor: darkBg,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Politician Dashboard",
          style: TextStyle(
            color: ttWhite,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        iconTheme: const IconThemeData(color: ttWhite),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.account_circle,
              color: ttWhite,
              size: 28,
            ),
            tooltip: "Profile & Settings",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                  const PoliticianProfileSettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          children: [
            dashboardCard(
              icon: Icons.flag,
              title: "Party Selection",
              subtitle: "Choose your party",
              iconColor: ttBlue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PartySelectionScreen(),
                  ),
                );
              },
            ),

            dashboardCard(
              icon: Icons.bar_chart,
              title: "Area Votes",
              subtitle: "Basic vote trends",
              iconColor: ttGreen,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BasicAreaVotesScreen(),
                  ),
                );
              },
            ),

            dashboardCard(
              icon: Icons.compare,
              title: "Party Comparison",
              subtitle: "Compare parties",
              iconColor: ttBlue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const BasicPartyComparisonScreen(),
                  ),
                );
              },
            ),

            // ✅ POLL VIEWER NAVIGATION ADDED
            dashboardCard(
              icon: Icons.poll,
              title: "Poll Viewer",
              subtitle: "Citizen poll insights",
              iconColor: ttOrange,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PoliticianPollViewerScreen(),
                  ),
                );
              },
            ),

            // ✅ ISSUE OVERVIEW
            dashboardCard(
              icon: Icons.report_problem,
              title: "Issue Overview",
              subtitle: "Public complaints",
              iconColor: ttGreen,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => IssueOverviewScreen(
                      politicianArea: "Karapakkam",
                    ),
                  ),
                );
              },
            ),

            // ✅ ANALYTICS & REPORTS NAVIGATION ADDED
            dashboardCard(
              icon: Icons.analytics,
              title: "Analytics & Reports",
              subtitle: "AI-driven reports",
              iconColor: ttBlue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AnalyticsReportsScreen(
                      area: "Karapakkam",
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  /// 🧱 DASHBOARD CARD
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