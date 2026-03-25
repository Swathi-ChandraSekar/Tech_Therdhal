import 'dart:convert';
import 'package:http/http.dart' as http;

class PoliticianPollService {
  static const String baseUrl = "http://192.168.1.7:8000"; // 🔴 your backend IP

  /// Fetch poll results for politicians (read-only)
  static Future<List<dynamic>> fetchPollResults(int pollId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/polls/results/$pollId"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load poll results");
    }
  }
}