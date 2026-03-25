import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'political_news_detail_screen.dart';

class PoliticalKnowledgeScreen extends StatefulWidget {
  const PoliticalKnowledgeScreen({super.key});

  @override
  State<PoliticalKnowledgeScreen> createState() =>
      _PoliticalKnowledgeScreenState();
}

class _PoliticalKnowledgeScreenState extends State<PoliticalKnowledgeScreen> {
  static const Color darkAzure = Color(0xFF00457D);
  static const Color azure = Color(0xFF2975BB);
  static const Color darkAzureDeep = Color(0xFF003662);
  static const Color darkBg = Color(0xFF0F172A);

  List<dynamic> newsList = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchNews();
  }

  Future<void> fetchNews() async {
    try {
      final url = Uri.parse("http://192.168.1.15:8000/api/news/political");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        setState(() {
          newsList = decoded["news"] ?? []; // ✅ SAFE
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
          errorMessage = "Failed to load news";
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = "Error fetching news";
      });
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case "Election":
        return Colors.red;
      case "Scheme":
        return Colors.blue;
      case "Policy":
        return Colors.green;
      default:
        return darkAzure;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:darkBg,
      appBar: AppBar(
        title: const Text(
          "Political Knowledge",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white, // 👈 change text color to white
          ),
        ),
        backgroundColor:darkBg,
        elevation: 0,
      ),
      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(color: darkAzure),
      )
          : errorMessage != null
          ? Center(
        child: Text(
          errorMessage!,
          style: const TextStyle(color: Colors.redAccent),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          final news = newsList[index] ?? {};

          final title = news["title"] is String
              ? news["title"]
              : (news["title"]?["en"] ?? "No Title");

          final summary = news["summary"] is String
              ? news["summary"]
              : (news["summary"]?["en"] ?? "Summary not available");

          final category = news["category"] ?? "Political News";


          final categoryColor =
          _getCategoryColor(category);

          return Card(
            color: azure,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 6,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Chip(
                    label: Text(category),
                    backgroundColor:
                    categoryColor.withOpacity(0.2),
                    labelStyle: TextStyle(
                      color: categoryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),

                  Text(
                    summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                PoliticalNewsDetailScreen(
                                  title: title,
                                  content: summary,
                                ),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: darkAzure,
                      ),
                      label: const Text(
                        "Read more",
                        style:
                        TextStyle(color: Colors.white),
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