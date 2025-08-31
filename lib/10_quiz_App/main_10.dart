import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:roqsal_guid_quiz_2026/10_quiz_App/auth/login.dart';
// import 'package:roqsal_guid_quiz_2026/10_quiz_App/quiz.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:roqsal_guid_quiz_2026/10_quiz_App/quiz.dart';
import 'package:roqsal_guid_quiz_2026/firebase_options.dart';
// import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    const ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    ),
  );
}
