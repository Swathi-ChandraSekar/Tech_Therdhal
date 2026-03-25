import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:http/http.dart' as http;
import 'ward_wise_party_screen.dart';

class LocalPartyMajorityScreen extends StatefulWidget {
  const LocalPartyMajorityScreen({super.key});

  @override
  State<LocalPartyMajorityScreen> createState() =>
      _LocalPartyMajorityScreenState();
}

class _LocalPartyMajorityScreenState
    extends State<LocalPartyMajorityScreen> {
  List<dynamic> partyData = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPartyMajority();
  }

  Future<void> fetchPartyMajority() async {
    final response = await http.get(
      Uri.parse(
          "http://YOUR_IP:8000/party-majority/central"),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      setState(() {
        partyData = jsonData["data"];
        isLoading = false;
      });
    }
  }

  List<PieChartSectionData> getSections() {
    final colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
    ];

    return List.generate(partyData.length, (i) {
      final party = partyData[i];
      return PieChartSectionData(
        value: party["vote_percent"].toDouble(),
        title: "${party["vote_percent"]}%",
        color: colors[i % colors.length],
        radius: 70,
        titleStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Local Party Majority"),
        backgroundColor: Colors.blue,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Party Vote Distribution",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            /// 🟢 PIE CHART
            SizedBox(
              height: 250,
              child: PieChart(
                PieChartData(
                  sections: getSections(),
                  centerSpaceRadius: 40,
                  sectionsSpace: 2,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// 🟡 LEGEND
            Column(
              children: partyData.map((party) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        color: party["party"] == "Party A"
                            ? Colors.blue
                            : party["party"] == "Party B"
                            ? Colors.red
                            : Colors.green,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "${party["party"]} - ${party["vote_percent"]}%",
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 30),

            /// 🔵 AI PREDICTION
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "AI Prediction:\nParty A is likely to maintain majority based on historical and current voting trends.",
                style: TextStyle(color: Colors.blue),
              ),
            ),

            const Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const WardWisePartyScreen(),
                  ),
                );
              },
              child: const Text("View Ward-wise Support"),
            ),
          ],
        ),
      ),
    );
  }
}
