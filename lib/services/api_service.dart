import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/guess_result.dart';
import '../models/tip_result.dart';
import '../models/give_up_result.dart';

class ApiService {
  static const String baseUrl = 'http://172.28.1.48:8000';

  static Future<GuessResult> submitGuess(String word) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/similarity?guess=${word.trim()}'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data.containsKey('unknown_word')) {
          throw Exception('Unknown word: ${data['unknown_word']}');
        }

        return GuessResult(word: word.trim(), similarity: data['similarity']);
      } else {
        throw Exception('Failed to get similarity: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  static Future<TipResult> getTip() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/tip'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return TipResult(tip: data['tip'], similarity: data['similarity']);
      } else {
        throw Exception('Failed to get tip: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  static Future<GiveUpResult> giveUp() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/giveup'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return GiveUpResult(word: data['word'], similarity: data['similarity']);
      } else {
        throw Exception('Failed to give up: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
