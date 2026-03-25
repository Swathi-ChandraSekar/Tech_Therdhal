import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'online_polling_screen.dart';
import 'issue_reporting_screen.dart';
import 'profile_settings_screen.dart';
import 'party_selection_screen.dart';
import 'basic_party_comparison_screen.dart';
import 'basic_area_votes_screen.dart';
import 'political_knowledge_screen.dart';
import 'location_detail_screen.dart';
import 'role_selection_screen.dart'; // ✅ ADD THIS
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Citizen Engagement App',

      // 👇 Splash → Role Selection
      home: const SplashScreen(),

      routes: {
        '/roleSelection': (context) => const RoleSelectionScreen(), // ✅ ADD
        '/onlinePolling': (context) => const OnlinePollingScreen(),
        '/issueReporting': (context) => const IssueReportingScreen(),
        '/profileSettings': (context) => const ProfileSettingsScreen(),
        '/partySelection': (context) => const PartySelectionScreen(),
        '/basicPartyComparison': (context) => const BasicPartyComparisonScreen(),
        '/basicAreaVotes': (context) => const BasicAreaVotesScreen(),
        '/politicalKnowledge': (context) => const PoliticalKnowledgeScreen(),
      },
    );
  }
}
