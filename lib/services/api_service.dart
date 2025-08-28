import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class ApiService {
  static const String baseUrl = "https://rickandmortyapi.com/api";
  static Future<List<Character>> fetchCharacters({int page = 1}) async {
    final response = await http.get(Uri.parse("$baseUrl/character?page=$page"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List results = data["results"];
      return results.map((json) => Character.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load characters");
    }
  }

  static Future<List<Character>> fetchAllCharacters() async {
    List<Character> allChars = [];
    int page = 1;
    bool hasNext = true;

    while (hasNext) {
      final response = await http.get(Uri.parse("$baseUrl/character?page=$page"));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List results = data['results'];
        allChars.addAll(results.map((json) => Character.fromJson(json)).toList());
        if (data['info']['next'] != null) {
          page++;
        } else {
          hasNext = false;
        }
      } else {
        throw Exception('Failed to load characters');
      }
    }

    return allChars;
  }
}
