import 'package:flutter/material.dart';
// import 'package:quizapp/data/model/category.dart';
// import 'package:quizapp/widgets/difficulty_card.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/widgets/difficulty_card.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/category.dart';

class DifficultyScreen extends StatelessWidget {
  final Category category;
  
  DifficultyScreen({required this.category});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Select Difficulty',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(height: 30),
              DifficultyCard(
                level: 'Easy',
                color: Colors.green,
                onTap: () => _startQuiz(context, 'easy'),
              ),
              SizedBox(height: 20),
              DifficultyCard(
                level: 'Medium',
                color: Colors.orange,
                onTap: () => _startQuiz(context, 'medium'),
              ),
              SizedBox(height: 20),
              DifficultyCard(
                level: 'Hard',
                color: Colors.red,
                onTap: () => _startQuiz(context, 'hard'),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  void _startQuiz(BuildContext context, String difficulty) {
    Navigator.pushNamed(
      context,
      '/quiz',
      arguments: {
        'categoryId': category.id,
        'difficulty': difficulty,
      }
    );
  }
}