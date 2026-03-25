import 'package:flutter/material.dart';

class PollViewerScreen extends StatelessWidget {
  PollViewerScreen({super.key});

  static const Color darkBg = Color(0xFF0F172A);
  static const Color cardBg = Color(0xFF1E293B);
  static const Color ttBlue = Color(0xFF1E4ED8);
  static const Color ttWhite = Color(0xFFFFFFFF);

  final List<Map<String, dynamic>> issues = [
    {
      "issue": "Poor Road Conditions",
      "votes": 1450,
      "percentage": 58,
    },
    {
      "issue": "Garbage Management",
      "votes": 950,
      "percentage": 38,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(title: const Text("Poll Viewer")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: issues.map((i) => card(i)).toList(),
      ),
    );
  }

  Widget card(Map<String, dynamic> i) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(i["issue"],
              style: const TextStyle(color: ttWhite, fontSize: 16)),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: i["percentage"] / 100,
            color: ttBlue,
          ),
        ],
      ),
    );
  }
}
