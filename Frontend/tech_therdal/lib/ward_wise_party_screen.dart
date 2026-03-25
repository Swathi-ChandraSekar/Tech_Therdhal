import 'package:flutter/material.dart';

class WardWisePartyScreen extends StatelessWidget {
  const WardWisePartyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ward-wise Party Support"),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _WardTile(
            ward: "Ward 1",
            party: "Party A",
            percentage: "60%",
          ),
          _WardTile(
            ward: "Ward 2",
            party: "Party B",
            percentage: "52%",
          ),
          _WardTile(
            ward: "Ward 3",
            party: "Party A",
            percentage: "58%",
          ),
          _WardTile(
            ward: "Ward 4",
            party: "Party C",
            percentage: "49%",
          ),
        ],
      ),
    );
  }
}

class _WardTile extends StatelessWidget {
  final String ward;
  final String party;
  final String percentage;

  const _WardTile({
    required this.ward,
    required this.party,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.location_city,
            color: Colors.blue),
        title: Text(ward),
        subtitle: Text("Majority: $party"),
        trailing: Text(
          percentage,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}