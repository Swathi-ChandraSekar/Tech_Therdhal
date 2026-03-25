import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/political_news_model.dart';
import '../models/political_news_model.dart';


class PoliticalNewsService {
  static const String baseUrl = "http://192.168.1.15:8000"; // your backend IP

  static Future<List<PoliticalNews>> fetchNews(String text) async {
    final response = await http.post(
      Uri.parse("$baseUrl/news/ai-summary"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"text": text}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return data.map((item) => PoliticalNews.fromJson(item)).toList();
    } else {
      throw Exception("Failed to load political news");
    }
  }
}
