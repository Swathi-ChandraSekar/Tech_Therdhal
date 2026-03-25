import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PoliticianPollViewerScreen extends StatefulWidget {
  const PoliticianPollViewerScreen({super.key});

  @override
  State<PoliticianPollViewerScreen> createState() =>
      _PoliticianPollViewerScreenState();
}

class _PoliticianPollViewerScreenState
    extends State<PoliticianPollViewerScreen> {

  static const Color ttBlue = Color(0xFF1E4ED8);
  static const Color cardBg = Color(0xFF1E293B);
  static const Color darkBg = Color(0xFF0F172A);
  static const Color textSoft = Color(0xFFE5E7EB);

  bool isLoading = true;
  List polls = [];

  @override
  void initState() {
    super.initState();
    fetchPollResults();
  }

  Future<void> fetchPollResults() async {
    try {
      final response = await http.get(
        Uri.parse("http://192.168.1.15:8000/polls/results"),
      );

      if (response.statusCode == 200) {
        setState(() {
          polls = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        isLoading = false;
      }
    } catch (e) {
      isLoading = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        title: const Text("Poll Results"),
        backgroundColor: ttBlue,
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : polls.isEmpty
          ? const Center(
        child: Text(
          "No poll data available",
          style: TextStyle(color: textSoft),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: polls.length,
        itemBuilder: (context, index) {
          final poll = polls[index];

          return Card(
            color: cardBg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.only(bottom: 18),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    poll["question"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  ...poll["results"].map<Widget>((opt) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              opt["option"],
                              style:
                              const TextStyle(color: textSoft),
                            ),
                          ),
                          Text(
                            "${opt["votes"]} votes",
                            style: const TextStyle(
                              color: Colors.orangeAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),

                  const Divider(color: Colors.white24),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "Total Votes: ${poll["total_votes"]}",
                      style: const TextStyle(
                        color: textSoft,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
