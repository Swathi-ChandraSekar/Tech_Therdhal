import 'package:flutter/material.dart';

class LocationDetailScreen extends StatelessWidget {
  final String locationName;

  const LocationDetailScreen({
    super.key,
    required this.locationName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Location Overview"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              locationName,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            _infoCard(
              title: "Party Majority",
              value: "Party A",
              icon: Icons.flag,
            ),
            _infoCard(
              title: "Vote Percentage",
              value: "Party A - 58%",
              icon: Icons.bar_chart,
            ),
            _infoCard(
              title: "Reported Issues",
              value: "Road damage, Water supply",
              icon: Icons.report_problem,
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "AI Insight:\nThis ward shows stable support with minor issues reported recently.",
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}