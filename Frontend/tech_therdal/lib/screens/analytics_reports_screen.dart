import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AnalyticsReportsScreen extends StatefulWidget {
  final String area;

  const AnalyticsReportsScreen({
    super.key,
    required this.area,
  });

  @override
  State<AnalyticsReportsScreen> createState() =>
      _AnalyticsReportsScreenState();
}

class _AnalyticsReportsScreenState
    extends State<AnalyticsReportsScreen> {

  static const Color ttBlue = Color(0xFF1E4ED8);
  static const Color darkBg = Color(0xFF0F172A);
  static const Color cardBg = Color(0xFF1E293B);
  static const Color textSoft = Color(0xFFE5E7EB);

  bool isLoading = true;
  Map<String, dynamic>? summary;

  @override
  void initState() {
    super.initState();
    fetchAnalytics();
  }

  Future<void> fetchAnalytics() async {
    try {
      final response = await http.get(
        Uri.parse(
          "http://192.168.1.15:8000/analytics/summary/${widget.area}",
        ),
      );

      if (response.statusCode == 200) {
        setState(() {
          summary = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        title: const Text("Analytics & Reports"),
        backgroundColor: ttBlue,
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : summary == null
          ? const Center(
        child: Text(
          "No analytics data available",
          style: TextStyle(color: textSoft),
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            _infoCard("Area", summary!["area"]),
            _infoCard("Total Votes", summary!["total_votes"].toString()),
            _infoCard("Majority Party", summary!["majority_party"]),

            const SizedBox(height: 20),

            const Text(
              "Party-wise Distribution",
              style: TextStyle(
                color: textSoft,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 12),

            ...summary!["party_distribution"].map<Widget>((p) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  p["party"],
                  style: const TextStyle(color: textSoft),
                ),
                trailing: Text(
                  "${p["votes"]} votes",
                  style: const TextStyle(
                    color: Colors.orangeAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: textSoft)),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}