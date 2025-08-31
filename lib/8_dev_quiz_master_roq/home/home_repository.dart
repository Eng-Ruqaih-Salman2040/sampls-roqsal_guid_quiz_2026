import 'dart:convert';


import 'package:flutter/services.dart';
import 'package:roqsal_guid_quiz_2026/8_dev_quiz_master_roq/shared/models/quiz_model.dart';
import 'package:roqsal_guid_quiz_2026/8_dev_quiz_master_roq/shared/models/user_model.dart';


class HomeRepository {
  Future<UserModel> getUser() async {
    final response = await rootBundle.loadString("lib/8_dev_quiz_master_roq/assets/database/user.json");
    final user = UserModel.fromJson(response);
    return user;
  }

  // Future<List<QuizModel>> getQuizzes() async {
  //   final response =
  //     await rootBundle.loadString("lib/8_dev_quiz_master_roq/assets/database/quizzes.json");
  //   final list = jsonDecode(response) as List;
  //   final quizzes = list.map((e) => QuizModel.fromMap(e)).toList();
  //   return quizzes;
  // }

  Future<List<QuizModel>> getQuizzes() async {
    final response = await rootBundle.loadString("lib/8_dev_quiz_master_roq/assets/database/quizzes.json");
    final decoded = jsonDecode(response) as List;

    // Flatten nested arrays
    final flattened = decoded.expand((item) {
      if (item is List) {
        return item; // Unnest inner array
      }
      return [item]; // Wrap single items
    }).toList();

    return flattened.map((e) => QuizModel.fromMap(e)).toList();
  }
}