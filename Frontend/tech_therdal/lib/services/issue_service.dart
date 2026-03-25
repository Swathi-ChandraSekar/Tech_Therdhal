import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/issue_model.dart';

class IssueService {
  static const String baseUrl = "http://192.168.1.15:8000";

  // ================= REPORT ISSUE =================
  static Future<void> reportIssue(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse("$baseUrl/issues/report"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(data),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to report issue");
    }
  }

  // ================= FETCH ISSUES BY AREA =================
  static Future<List<IssueModel>> fetchIssuesByArea(String area) async {
    final response = await http.get(
      Uri.parse("$baseUrl/issues/area/$area"),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => IssueModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load issues");
    }
  }
}