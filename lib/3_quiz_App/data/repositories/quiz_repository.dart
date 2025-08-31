import 'dart:convert';
import 'package:http/http.dart' as http;
// import 'package:quizapp/data/model/category.dart';
// import 'package:quizapp/data/model/question.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/question.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/category.dart';
// import 'package:quizapp/utility/api.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/utility/api.dart';

class QuizRepository {
  Future<List<Category>> getCategories() async {
    try {
      final response = await http.get(Uri.parse(Api.category));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => Category.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load categories: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<List<Question>> getQuestions(int categoryId, String difficulty) async {
    try {
      final response = await http.get(
        Uri.parse('${Api.quiz}?cat_id=$categoryId&difficulty=$difficulty')
      );
      
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => Question.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load questions: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<void> saveScore(
    int userId, 
    int categoryId, 
    int score, 
    int total, 
    String difficulty
  ) async {
    try {
      final response = await http.post(
        Uri.parse(Api.score),
        body: json.encode({
          'user_id': userId,
          'category_id': categoryId,
          'score': score,
          'total_questions': total,
          'difficulty': difficulty,
        }),
        headers: {'Content-Type': 'application/json'},
      );
      
      if (response.statusCode != 200) {
        final error = json.decode(response.body)['error'] ?? 'Failed to save score';
        throw Exception(error);
      }
    } catch (e) {
      throw Exception('Save score failed: $e');
    }
  }
}