import 'dart:convert';
import 'package:http/http.dart' as http;

class PollService {
  static const String baseUrl = "http://192.168.1.15:8000";

  static Future<Map<String, dynamic>> submitVote({
    required int citizenId,
    required int pollId,
    required String option,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/polls/vote"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "citizen_id": citizenId,
        "poll_id": pollId,
        "option": option,
      }),
    );

    return jsonDecode(response.body);
  }
}
