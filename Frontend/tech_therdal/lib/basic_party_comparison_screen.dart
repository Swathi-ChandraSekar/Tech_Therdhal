import 'package:flutter/material.dart';

class BasicPartyComparisonScreen extends StatelessWidget {
  const BasicPartyComparisonScreen({super.key});

  // Tech Therdal Logo Colors
  static const Color ttBlue = Color(0xFF1E4ED8);
  static const Color ttOrange = Color(0xFFF59E0B);
  static const Color ttGreen = Color(0xFF16A34A);
  static const Color darkBg = Color(0xFF0F172A);
  static const Color cardBg = Color(0xFF1E293B);
  static const Color textSoft = Color(0xFFE5E7EB);
  static const Color ttWhite  = Color(0xFFFFFFFF); // Main Text

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        title: const Text("Party Comparison"),
        backgroundColor: ttBlue,
        foregroundColor: ttWhite,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Party Support Comparison (Last 1 Year)",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textSoft,
              ),
            ),

            const SizedBox(height: 25),

            _barRow(
              label: "Selected Party",
              percentage: 58,
              color: ttBlue,
            ),

            _barRow(
              label: "Other Parties",
              percentage: 42,
              color: ttOrange,
            ),

            const SizedBox(height: 30),

            // Summary card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Data Summary:\n"
                    "Based on recorded voting participation over the past year, "
                    "the selected party shows comparatively higher engagement levels.",
                style: TextStyle(
                  color: textSoft,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Divider(color: Colors.white30),

            ListTile(
              leading: const Icon(Icons.lock, color: ttOrange),
              title: const Text(
                "Advanced Metrics",
                style: TextStyle(color: textSoft),
              ),
              subtitle: const Text(
                "Vote swing, demographics, sentiment analysis",
                style: TextStyle(color: textSoft),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: ttWhite),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    backgroundColor: cardBg,
                    title: const Text(
                      "Premium Feature",
                      style: TextStyle(color: ttWhite),
                    ),
                    content: const Text(
                      "Detailed analytics and advanced comparisons "
                          "are available with Premium access.",
                      style: TextStyle(color: textSoft),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "OK",
                          style: TextStyle(color: ttOrange),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Bar UI
  Widget _barRow({
    required String label,
    required int percentage,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label – $percentage%",
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: textSoft,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 22,
            width: percentage * 3.0,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ],
      ),
    );
  }
}
