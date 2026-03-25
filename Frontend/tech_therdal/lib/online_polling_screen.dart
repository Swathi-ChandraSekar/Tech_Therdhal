import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class OnlinePollingScreen extends StatefulWidget {
  const OnlinePollingScreen({super.key});

  @override
  State<OnlinePollingScreen> createState() => _OnlinePollingScreenState();
}

class _OnlinePollingScreenState extends State<OnlinePollingScreen> {
  bool hasVoted = false;

  static const Color ttBlue = Color(0xFF1E4ED8);
  static const Color ttRed = Color(0xFFFF0000);
  static const Color ttGreen = Color(0xFF16A34A);
  static const Color ttOrange = Color(0xFFF59E0B);
  static const Color darkBg = Color(0xFF0F172A);
  static const Color textSoft = Color(0xFFE5E7EB);

  Future<void> submitVote(String option) async {
    if (hasVoted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Multiple voting blocked")),
      );
      return;
    }

    try {
      final uri = Uri.http(
        "192.168.1.15:8000",
        "/polls/vote",
        {
          "citizen_id": "101",
          "poll_id": "1",
          "option": option,
        },
      );

      final response = await http.post(uri);

      if (response.statusCode == 200) {
        setState(() => hasVoted = true);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Vote submitted successfully"),
            backgroundColor: ttBlue,
          ),
        );
      }
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Server error")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(title: const Text("Online Polling")),
      body: Column(
        children: [
          const SizedBox(height: 30),
          const Text(
            "Which party do you support?",
            style: TextStyle(color: textSoft, fontSize: 18),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              voteButton("DMK", ttRed, "A"),
              voteButton("AIADMK", ttGreen, "B"),
              voteButton("BJP", ttOrange, "C"),
            ],
          ),
        ],
      ),
    );
  }

  Widget voteButton(String label, Color color, String option) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: color),
          onPressed: () => submitVote(option),
          child: Text(label),
        ),
      ),
    );
  }
}
