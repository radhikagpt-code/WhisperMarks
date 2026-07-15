import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://127.0.0.1:8000";

  // ===========================
  // Get all memories
  // ===========================
  static Future<List<dynamic>> getMemories() async {
    final response = await http.get(
      Uri.parse("$baseUrl/memories"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load memories");
    }
  }

  static Future<List<dynamic>> search(String keyword) async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/search?keyword=${Uri.encodeComponent(keyword)}",
      ),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Search failed");
    }
  }

  // ===========================
  // Add memory
  // ===========================
  static Future<void> addMemory(
    String title,
    String content,
    String category,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/memory"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "title": title,
        "content": content,
        "category": category,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to add memory");
    }
  }

  static Future<void> updateMemory(
    int id,
    String title,
    String content,
    String category,
  ) async {
    final response = await http.put(
      Uri.parse("$baseUrl/memory/$id"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "title": title,
        "content": content,
        "category": category,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update memory");
    }
  }

  // ===========================
  // Delete memory
  // ===========================
  static Future<void> deleteMemory(int id) async {
    print("Deleting ID: $id");

    final response = await http.delete(
      Uri.parse("$baseUrl/memory/$id"),
    );

    print("Status Code: ${response.statusCode}");
    print("Response: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception("Failed to delete memory");
    }
  }

  // ===========================
  // Summarize text
  // ===========================
  static Future<String> summarize(String text) async {
    final response = await http.post(
      Uri.parse(
        "$baseUrl/summarize?text=${Uri.encodeComponent(text)}",
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["summary"];
    } else {
      throw Exception("Failed to summarize");
    }
  }
}