import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:roqsal_guid_quiz_2026/2_quiz_App/data/categories.dart';
import 'package:roqsal_guid_quiz_2026/2_quiz_App/page/category_page.dart';
// import 'package:quiz_app_example/data/categories.dart';
// import 'package:quiz_app_example/page/category_page.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(Main2_MyApp());
}

class Main2_MyApp extends StatelessWidget {
  static final String title = 'Quiz App';

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: title,
    theme: ThemeData(primarySwatch: Colors.deepOrange),
    home: CategoryPage(category: categories.first),
  );
}
