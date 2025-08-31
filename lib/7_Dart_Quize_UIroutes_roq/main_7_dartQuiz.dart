
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

//import '../All_UI_DartFiles_roq/my_app_settings.dart';
//import '../thems_roq.dart';
import 'screens/Quiz_UserInfo_roq.dart';
import 'screens/quiz.dart';
import 'screens/result.dart';
import 'screens/start.dart';
import 'theme_roq2025.dart';


void main() => runApp(Main7_Dart_QuizUI_Roq());

class Main7_Dart_QuizUI_Roq extends StatelessWidget {

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      // theme: Provider.of<MyAppSettings>(context).isDarkMode
      //     ?
      // darkThemeData(context):
      // lightThemeData(context),

      theme: lightPurpleTheme,
      darkTheme: darkPurpleTheme,
      themeMode: ThemeMode.system, // or ThemeMode.dark / ThemeMode.light

      routes: {
        'start': (context) => Start(),
        'quiz': (context) => Quiz(),
        'result': (context) => Result(),
        'userInfo':(context)=>Quiz_UserInfo_Roq(),
      },
      home: Quiz_UserInfo_Roq(),
    );
  }

  const Main7_Dart_QuizUI_Roq({Key? key}) : super(key: key);
}