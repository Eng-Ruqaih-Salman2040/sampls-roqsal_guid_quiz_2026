import 'package:flutter/material.dart';
// import 'package:quizapp/data/model/user.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/user.dart';

class ProfileScreen extends StatelessWidget {
  // In a real app, you would get this from BLoC or Provider
  final UserModel user = UserModel(id: 1, email: 'user@example.com', username: 'QuizMaster');
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage('https://via.placeholder.com/150'),
            ),
            SizedBox(height: 20),
            Text(
              user.username,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: 10),
            Text(user.email),
            SizedBox(height: 30),
            ListTile(
              leading: Icon(Icons.history),
              title: Text('Quiz History'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text('Achievements'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Sign Out'),
              onTap: () {
                // Implement sign out
              },
            ),
          ],
        ),
      ),
    );
  }
}