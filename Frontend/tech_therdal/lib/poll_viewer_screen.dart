import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PollViewerScreen extends StatelessWidget {
  static const Color darkBg = Color(0xFF0F172A);
  static const Color textSoft = Color(0xFFE5E7EB);
  static const Color ttWhite = Color(0xFFFFFFFF);
  static const Color ttOrange = Color(0xFFF59E0B);

  Future<Map<String, dynamic>> fetchPollResults() async {
    final response = await http.get(
      Uri.parse("http://192.168.1.15:8000/api/polls/results/1"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body)["results"];
    } else {
      throw Exception("Failed to load poll data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        backgroundColor: darkBg,
        title: const Text("Poll Viewer", style: TextStyle(color: ttWhite)),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: fetchPollResults(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No votes yet", style: TextStyle(color: ttWhite)),
            );
          }

          final results = snapshot.data!;
          final totalVotes =
          results.values.fold<int>(0, (a, b) => a + (b as int));

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: results.entries.map((entry) {
                final percent = entry.value / totalVotes;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${entry.key} • ${entry.value} votes",
                        style: const TextStyle(color: textSoft),
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          height: 18,
                          color: Colors.white12,
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: percent,
                            child: Container(color: ttOrange),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}