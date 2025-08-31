import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'screens/welcome/welcome_screen.dart';

void main() {
  runApp(const Main6_DartQuize_Roq());
}

class Main6_DartQuize_Roq extends StatelessWidget {
  const Main6_DartQuize_Roq({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Quiz App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          secondary: Colors.deepOrange,
          error: const Color.fromRGBO(176, 0, 32, 1),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        tabBarTheme: const TabBarTheme(
          labelColor: Colors.deepOrange,
          unselectedLabelColor: Colors.black,
        ),
        dividerColor: Colors.black12,
        primaryColor: Colors.white54,
        dialogTheme: const DialogTheme(
          backgroundColor: Colors.white,
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
            fontFamily: 'OpenSans',
          ),
          contentTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontFamily: 'OpenSans',
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.grey.shade700),
          shadowColor: Colors.black,
          elevation: 2,
          titleTextStyle: const TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontFamily: 'OpenSans',
          ),
        ),
        textTheme: ThemeData.light().textTheme.apply(fontFamily: 'OpenSans'),
        primaryTextTheme: ThemeData.light().primaryTextTheme.apply(
          bodyColor: Colors.black,
          fontFamily: 'OpenSans',
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: Colors.deepOrange,
          secondary: Colors.deepOrangeAccent,
          error: const Color.fromRGBO(207, 102, 121, 1),
        ),
        scaffoldBackgroundColor: const Color.fromRGBO(18, 18, 18, 1),
        iconTheme: const IconThemeData(color: Color.fromRGBO(226, 226, 226, 1)),
        dividerColor: Colors.white60,
        dialogTheme: const DialogTheme(
          backgroundColor: Color.fromRGBO(31, 31, 31, 1),
          titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            fontFamily: 'OpenSans',
          ),
          contentTextStyle: TextStyle(
            fontSize: 16,
            fontFamily: 'OpenSans',
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromRGBO(31, 31, 31, 1),
        ),
        cardColor: const Color.fromRGBO(31, 31, 31, 1),
        textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: const Color.fromRGBO(226, 226, 226, 1),
          fontFamily: 'OpenSans',
        ),
        primaryTextTheme: ThemeData.dark().primaryTextTheme.apply(
          bodyColor: const Color.fromRGBO(226, 226, 226, 1),
          fontFamily: 'OpenSans',
        ),
        tabBarTheme: const TabBarTheme(
          labelColor: Colors.deepOrange,
          unselectedLabelColor: Colors.white,
        ),
      ),
      home:  WelcomeScreen(),
    );
  }
}
