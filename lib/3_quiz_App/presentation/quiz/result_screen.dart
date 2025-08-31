import 'package:flutter/material.dart';
// import 'package:quizapp/presentation/dashboard/dashboard_screen.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/user.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/presentation/dashboard/dashboard_screen.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int total;
  final int categoryId;
  
  const ResultScreen({
    required this.score,
    required this.total,
    required this.categoryId,
  });
  
  @override
  Widget build(BuildContext context) {
    final percentage = (score / total * 100).round();
    
    return Scaffold(
      appBar: AppBar(title: Text('Quiz Result')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Your Score',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: 20),
              Text(
                '$score / $total',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: percentage >= 70 ? Colors.green : 
                         percentage >= 50 ? Colors.orange : Colors.red,
                ),
              ),
              SizedBox(height: 10),
              Text(
                '($percentage%)',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(height: 30),
              if (percentage == 100)
                Column(
                  children: [
                    Icon(Icons.emoji_events, size: 60, color: Colors.amber),
                    SizedBox(height: 10),
                    Text(
                      'Perfect Score!',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
              SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => DashboardScreen(user: UserModel(id: 1, email: '', username: ''))),
                      (route) => false,
                    ),
                    child: Text('Dashboard'),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Try Again'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}