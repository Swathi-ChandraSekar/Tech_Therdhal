import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../services/issue_service.dart';

class IssueReportingScreen extends StatefulWidget {
  const IssueReportingScreen({super.key});

  @override
  State<IssueReportingScreen> createState() => _IssueReportingScreenState();
}

class _IssueReportingScreenState extends State<IssueReportingScreen> {
  String selectedCategory = "Roads";
  final TextEditingController issueController = TextEditingController();

  double severity = 1;
  String location = "Not selected";
  XFile? pickedImage;

  final ImagePicker _picker = ImagePicker();

  final List<String> categories = [
    "Roads",
    "Water",
    "Electricity",
    "Safety",
    "Education",
  ];

  // Theme colors
  static const Color ttBlue = Color(0xFF1E4ED8);
  static const Color ttOrange = Color(0xFFF59E0B);
  static const Color ttGreen = Color(0xFF16A34A);
  static const Color darkBg = Color(0xFF0F172A);
  static const Color cardBg = Color(0xFF1E293B);
  static const Color textSoft = Color(0xFFE5E7EB);
  static const Color white = Colors.white;

  @override
  void dispose() {
    issueController.dispose();
    super.dispose();
  }

  // Mock AI category suggestion
  void autoSuggestCategory(String input) {
    input = input.toLowerCase();

    setState(() {
      if (input.contains("pothole") || input.contains("road")) {
        selectedCategory = "Roads";
      } else if (input.contains("water")) {
        selectedCategory = "Water";
      } else if (input.contains("electric") || input.contains("power")) {
        selectedCategory = "Electricity";
      } else if (input.contains("crime") || input.contains("safety")) {
        selectedCategory = "Safety";
      } else if (input.contains("school") || input.contains("education")) {
        selectedCategory = "Education";
      }
    });
  }

  String getSeverityLabel() {
    if (severity <= 2) return "Low";
    if (severity <= 4) return "Medium";
    return "High";
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => pickedImage = image);
    }
  }

  void pickLocation() {
    setState(() {
      location = "Lat: 12.9716, Lon: 77.5946";
    });
  }

  void submitIssue() async {
    if (issueController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please describe the issue")),
      );
      return;
    }

    final issueData = {
      "citizen_id": 1, // 🔴 temp value
      "title": issueController.text.split(" ").take(5).join(" "),
      "description": issueController.text,
      "category": selectedCategory,
      "area": "Karapakkam", // 🔴 IMPORTANT
      "severity": getSeverityLabel(),
      "latitude": 12.9716,
      "longitude": 77.5946,
    };

    try {
      await IssueService.reportIssue(issueData);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Issue reported successfully")),
      );

      issueController.clear();
      setState(() {
        severity = 1;
        pickedImage = null;
        location = "Not selected";
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to report issue")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        title: const Text("Report an Issue"),
        backgroundColor: ttBlue,
        foregroundColor: white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Select Category",
                style: TextStyle(color: white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: selectedCategory,
              dropdownColor: cardBg,
              decoration: _inputDecoration(),
              items: categories
                  .map((cat) => DropdownMenuItem(
                value: cat,
                child:
                Text(cat, style: const TextStyle(color: white)),
              ))
                  .toList(),
              onChanged: (val) => setState(() => selectedCategory = val!),
            ),

            const SizedBox(height: 20),

            const Text("Describe the Issue",
                style: TextStyle(color: white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),

            TextField(
              controller: issueController,
              maxLines: 4,
              style: const TextStyle(color: white),
              onChanged: autoSuggestCategory,
              decoration: _inputDecoration(
                  hint: "Explain the problem briefly"),
            ),

            const SizedBox(height: 20),

            Text("Severity: ${getSeverityLabel()}",
                style: const TextStyle(color: white)),
            Slider(
              value: severity,
              min: 1,
              max: 5,
              divisions: 4,
              activeColor: ttOrange,
              onChanged: (val) => setState(() => severity = val),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Icon(Icons.location_on, color: ttGreen),
                const SizedBox(width: 8),
                Expanded(
                    child:
                    Text("Location: $location", style: const TextStyle(color: white))),
                TextButton(
                    onPressed: pickLocation,
                    child: const Text("Pick", style: TextStyle(color: ttOrange))),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Icon(Icons.image, color: ttBlue),
                const SizedBox(width: 8),
                Expanded(
                    child: Text(
                        pickedImage != null
                            ? "Image Selected"
                            : "No Image Selected",
                        style: const TextStyle(color: white))),
                TextButton(
                    onPressed: pickImage,
                    child: const Text("Upload", style: TextStyle(color: ttOrange))),
              ],
            ),

            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed:
                issueController.text.isEmpty ? null : submitIssue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ttOrange,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 32, vertical: 14),
                ),
                child: const Text("Submit Issue",
                    style:
                    TextStyle(color: white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: textSoft),
      filled: true,
      fillColor: cardBg,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none),
    );
  }
}
