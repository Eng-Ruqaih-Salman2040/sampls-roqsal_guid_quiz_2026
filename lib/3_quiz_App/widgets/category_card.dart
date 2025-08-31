import 'package:flutter/material.dart';
// import 'package:quizapp/data/model/category.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/category.dart';
// import 'package:quizapp/utility/api.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/utility/api.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;
  
  const CategoryCard({
    required this.category,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(Api.getPhotoUrl('category', category.id)),
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              category.name,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}