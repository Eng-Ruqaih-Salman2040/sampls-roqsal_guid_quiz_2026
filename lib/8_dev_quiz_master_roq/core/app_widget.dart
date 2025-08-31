
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:roqsal_guid_quiz_2026/8_dev_quiz_master_roq/splash/splash_page.dart';

class Main8_AppWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
      )
    );
    return MaterialApp(
      title: "DevQuiz",
      home: SplashPage(),
    );
  }
}
