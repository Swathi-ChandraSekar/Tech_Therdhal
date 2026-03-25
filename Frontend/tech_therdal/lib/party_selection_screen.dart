import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PartySelectionScreen extends StatefulWidget {
  const PartySelectionScreen({super.key});

  @override
  State<PartySelectionScreen> createState() => _PartySelectionScreenState();
}

class _PartySelectionScreenState extends State<PartySelectionScreen> {
  // 🌈 Tech Therdal Logo Colors
  static const Color ttBlue = Color(0xFF1E4ED8);
  static const Color ttOrange = Color(0xFFF59E0B);
  static const Color ttWhite = Color(0xFFFFFFFF);
  static const Color ttGreen = Color(0xFF16A34A);

  static const Color darkBg = Color(0xFF0F172A);
  static const Color cardBg = Color(0xFF1E293B);
  static const Color textSoft = Color(0xFFE5E7EB);

  String selectedParty = "Party A";
  bool isConfirmed = false;

  final List<String> parties = [
    "Party A",
    "Party B",
    "Party C",
    "Independent",
  ];

  final Map<String, IconData> partyIcons = {
    "Party A": Icons.flag,
    "Party B": Icons.how_to_vote,
    "Party C": Icons.groups,
    "Independent": Icons.person,
  };

  @override
  void initState() {
    super.initState();
    _loadSavedParty();
  }

  /// Load saved party selection from SharedPreferences
  Future<void> _loadSavedParty() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedParty = prefs.getString('selectedParty');
    bool? confirmed = prefs.getBool('isConfirmed');
    if (savedParty != null) {
      setState(() {
        selectedParty = savedParty;
        isConfirmed = confirmed ?? false;
      });
    }
  }

  /// Save party selection locally
  Future<void> _savePartySelection() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedParty', selectedParty);
    await prefs.setBool('isConfirmed', true);
  }

  void confirmSelection() {
    setState(() {
      isConfirmed = true;
    });

    _savePartySelection();

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: ttBlue,
        content: Text(
          "Party '$selectedParty' selected successfully",
          style: const TextStyle(color: Colors.white),
        ),
        duration: const Duration(seconds: 2),
      ),
    );

    // ✅ Here you can trigger personalized analytics/dashboard logic
    // Example:
    // Navigator.push(context, MaterialPageRoute(
    //   builder: (_) => PersonalizedDashboardScreen(party: selectedParty),
    // ));
  }

  void showConfirmDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: cardBg,
        title: const Text(
          "Confirm Party Selection",
          style: TextStyle(color: ttWhite),
        ),
        content: Text(
          "You have selected $selectedParty.\n\n"
              "This choice will personalize AI analytics and dashboards.",
          style: const TextStyle(color: textSoft),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: ttOrange),
            onPressed: confirmSelection,
            child: const Text(
              "Confirm",
              style: TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: darkBg,
        centerTitle: true,
        title: const Text(
          "Party Selection",
          style: TextStyle(
            color: ttWhite,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        iconTheme: const IconThemeData(color: ttWhite),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            const Text(
              "Choose Your Political Party",
              style: TextStyle(
                color: ttWhite,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            /// PARTY DROPDOWN
            DropdownButtonFormField<String>(
              value: selectedParty,
              dropdownColor: cardBg,
              items: parties.map(
                    (party) => DropdownMenuItem(
                  value: party,
                  child: Row(
                    children: [
                      Icon(
                        partyIcons[party],
                        color: ttOrange,
                        size: 18,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        party,
                        style: const TextStyle(color: ttWhite),
                      ),
                    ],
                  ),
                ),
              ).toList(),
              onChanged: isConfirmed
                  ? null
                  : (value) {
                setState(() {
                  selectedParty = value!;
                });
              },
              decoration: InputDecoration(
                labelText: "Political Party",
                labelStyle: const TextStyle(color: textSoft),
                filled: true,
                fillColor: isConfirmed ? cardBg.withOpacity(0.6) : cardBg,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: ttBlue.withOpacity(0.4)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: ttBlue, width: 1.5),
                ),
              ),
              iconEnabledColor: ttWhite,
            ),
            const SizedBox(height: 20),

            /// SELECTED PARTY PREVIEW
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ttBlue.withOpacity(0.4)),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: ttOrange.withOpacity(0.2),
                    child: Icon(
                      partyIcons[selectedParty],
                      color: ttOrange,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      "Selected Party: $selectedParty\n"
                          "AI insights will be aligned with this choice",
                      style: const TextStyle(color: textSoft, height: 1.4),
                    ),
                  ),
                  if (isConfirmed)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: ttGreen,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        "✅ Confirmed",
                        style: TextStyle(
                            color: ttWhite, fontWeight: FontWeight.bold),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            /// WHY THIS MATTERS
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Why Party Selection Matters?",
                    style: TextStyle(
                      color: ttWhite,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "• Tailors voter trend analysis\n"
                        "• Improves constituency predictions\n"
                        "• Filters AI insights relevant to your ideology",
                    style: TextStyle(color: textSoft, height: 1.5),
                  ),
                ],
              ),
            ),
            const Spacer(),

            /// CONFIRM BUTTON
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ttOrange,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: isConfirmed ? null : showConfirmDialog,
                child: const Text(
                  "Confirm Party",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
