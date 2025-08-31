import 'package:flutter/material.dart';
// import 'package:quizapp/data/model/category.dart';
// import 'package:quizapp/data/repositories/quiz_repository.dart';
// import 'package:quizapp/presentation/quiz/difficulty_screen.dart';
// import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/question.dart';
// import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/category.dart'
// import 'package:quizapp/widgets/category_card.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/repositories/quiz_repository.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/presentation/quiz/difficulty_screen.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/widgets/category_card.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/category.dart';

class CategoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Category')),
      body: FutureBuilder<List<Category>>(
        future: QuizRepository().getCategories(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          
          final categories = snapshot.data ?? [];
          if (categories.isEmpty) {
            return Center(child: Text('No categories available'));
          }
          
          return GridView.builder(
            padding: EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.8,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return CategoryCard(
                category: categories[index],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DifficultyScreen(category: categories[index]),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}