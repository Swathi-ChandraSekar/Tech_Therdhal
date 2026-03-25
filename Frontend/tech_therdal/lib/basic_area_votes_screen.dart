import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BasicAreaVotesScreen extends StatefulWidget {
  const BasicAreaVotesScreen({super.key});

  @override
  State<BasicAreaVotesScreen> createState() => _BasicAreaVotesScreenState();
}

class _BasicAreaVotesScreenState extends State<BasicAreaVotesScreen> {
  // 🌈 Tech Therdal Logo Colors
  static const Color ttBlue = Color(0xFF1E4ED8);
  static const Color ttOrange = Color(0xFFF59E0B);
  static const Color ttGreen = Color(0xFF16A34A);
  static const Color ttWhite = Color(0xFFFFFFFF);

  static const Color darkBg = Color(0xFF0F172A);
  static const Color cardBg = Color(0xFF1E293B);
  static const Color textSoft = Color(0xFFE5E7EB);

  String selectedParty = "Party A"; // Default party
  bool isConfirmed = false;

  // Example votes for all parties in 4 areas
  Map<String, Map<String, int>> allVotes = {
    "Party A": {"Area 1": 1200, "Area 2": 950, "Area 3": 780, "Area 4": 650},
    "Party B": {"Area 1": 800, "Area 2": 600, "Area 3": 400, "Area 4": 500},
    "Party C": {"Area 1": 600, "Area 2": 500, "Area 3": 300, "Area 4": 400},
    "Independent": {"Area 1": 450, "Area 2": 350, "Area 3": 200, "Area 4": 300},
  };

  Map<String, int> areaVotes = {};

  @override
  void initState() {
    super.initState();
    _loadSelectedParty();
  }

  // Load selected party from SharedPreferences
  Future<void> _loadSelectedParty() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? party = prefs.getString('selectedParty');
    bool? confirmed = prefs.getBool('isConfirmed');

    if (party != null && confirmed == true) {
      setState(() {
        selectedParty = party;
        isConfirmed = true;
        areaVotes = allVotes[selectedParty]!;
      });
    } else {
      setState(() {
        areaVotes = allVotes[selectedParty]!;
      });
    }
  }

  // Pull-to-refresh placeholder
  Future<void> _refreshData() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      // Simulate small changes for demo purposes
      areaVotes["Area 2"] = (areaVotes["Area 2"]! + 10);
      areaVotes["Area 3"] = (areaVotes["Area 3"]! + 15);
    });
  }

  // Total votes
  int get totalVotes => areaVotes.values.reduce((a, b) => a + b);

  // Generate AI insight
  String get aiInsight {
    var maxArea =
        areaVotes.entries.reduce((a, b) => a.value > b.value ? a : b).key;
    var minArea =
        areaVotes.entries.reduce((a, b) => a.value < b.value ? a : b).key;
    return "🤖 AI Insight for $selectedParty:\n$maxArea shows the highest turnout. $minArea requires focused outreach.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: darkBg,
        centerTitle: true,
        title: Text(
          "$selectedParty - Area Votes",
          style: const TextStyle(
            color: ttWhite,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        iconTheme: const IconThemeData(color: ttWhite),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            /// TOTAL VOTES
            const Text(
              "Total Votes (Last 30 Days)",
              style: TextStyle(color: textSoft, fontSize: 14),
            ),
            const SizedBox(height: 6),
            Text(
              "$totalVotes Votes",
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: ttGreen,
              ),
            ),

            const SizedBox(height: 28),

            /// SECTION TITLE
            const Text(
              "Votes by Area",
              style: TextStyle(
                color: ttWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            /// AREA VOTE BARS
            ...areaVotes.entries.map((entry) => _areaVoteBar(entry.key, entry.value)),

            const SizedBox(height: 28),

            /// BAR CHART VISUAL
            SizedBox(
              height: 180,
              child: BarChart(
                BarChartData(
                  backgroundColor: cardBg,
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (value, _) => Text(
                          value.toInt().toString(),
                          style: const TextStyle(color: textSoft, fontSize: 10),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, _) {
                          if (value.toInt() < areaVotes.keys.length) {
                            return Text(
                              areaVotes.keys.elementAt(value.toInt()),
                              style: const TextStyle(color: textSoft, fontSize: 10),
                            );
                          }
                          return const Text("");
                        },
                      ),
                    ),
                  ),
                  barGroups: areaVotes.entries
                      .mapIndexed((index, entry) => BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: entry.value.toDouble(),
                        color: index.isEven ? ttBlue : ttOrange,
                        width: 18,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ],
                  ))
                      .toList(),
                ),
              ),
            ),

            const SizedBox(height: 28),

            /// AI INSIGHT CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                aiInsight,
                style: const TextStyle(color: textSoft, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// AREA VOTE BAR WIDGET
  Widget _areaVoteBar(String area, int votes) {
    int maxVotes = areaVotes.values.reduce((a, b) => a > b ? a : b);
    double percent = votes / maxVotes;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$area • $votes",
                style: const TextStyle(color: ttWhite, fontWeight: FontWeight.w500),
              ),
              IconButton(
                icon: const Icon(Icons.info_outline, size: 18, color: ttOrange),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      backgroundColor: cardBg,
                      title: Text("$area Details", style: const TextStyle(color: ttWhite)),
                      content: Text(
                        "Votes for $selectedParty: $votes\n"
                            "Turnout: ${(percent * 100).toStringAsFixed(1)}%\n"
                            "Recommended action: Focused outreach if below max area.",
                        style: const TextStyle(color: textSoft),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              height: 18,
              width: double.infinity,
              color: Colors.white12,
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: percent,
                child: Container(color: ttGreen),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Helper extension for map iteration with index
extension IndexedMap<K, V> on Iterable<MapEntry<K, V>> {
  Iterable<T> mapIndexed<T>(T Function(int index, MapEntry<K, V> e) f) sync* {
    int i = 0;
    for (var e in this) {
      yield f(i, e);
      i++;
    }
  }
}
