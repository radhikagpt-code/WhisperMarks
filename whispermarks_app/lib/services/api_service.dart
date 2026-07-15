import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/memory.dart';

class ApiService {
  // CHANGE THIS WHEN TESTING ON PHONE
  static const String baseUrl = "http://127.0.0.1:8000";

  Future<List<Memory>> getMemories() async {
    final response = await http.get(
      Uri.parse("$baseUrl/memories"),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data.map((e) => Memory.fromJson(e)).toList();
    }

    throw Exception("Failed to load memories");
  }

  Future<void> addMemory(
      String title,
      String content,
      String category,
      ) async {

    await http.post(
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
  }

  Future<void> deleteMemory(int id) async {
    await http.delete(
      Uri.parse("$baseUrl/memory/$id"),
    );
  }
}