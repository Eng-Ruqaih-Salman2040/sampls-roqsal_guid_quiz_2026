import 'package:flutter/material.dart';
// import 'package:quiz_app_example/model/category.dart';
// import 'package:quiz_app_example/model/option.dart';
// import 'package:quiz_app_example/model/question.dart';
// import 'package:quiz_app_example/widget/questions_widget.dart';
import 'package:roqsal_guid_quiz_2026/2_quiz_App/model/category.dart';
import 'package:roqsal_guid_quiz_2026/2_quiz_App/model/option.dart';
import 'package:roqsal_guid_quiz_2026/2_quiz_App/model/question.dart';
import 'package:roqsal_guid_quiz_2026/2_quiz_App/widget/questions_widget.dart';

class CategoryPage extends StatefulWidget {
  final Category category;

  const CategoryPage({Key? key, required this.category}) : super(key: key);

  @override
  _CategoryPageState createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
 late PageController controller;
  late Question question;

  @override
  void initState() {
    super.initState();

    controller = PageController();
    question = widget.category.questions.first;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: QuestionsWidget(
          category: widget.category,
          controller: controller,
          onChangedPage: (index) => nextQuestion(index: index),
          onClickedOption: selectOption,
        ),
      );

  void selectOption(Option option) {
    if (question.isLocked) {
      return;
    } else {
      setState(() {
        question.isLocked = true;
        question.selectedOption = option;
      });
    }
  }

  void nextQuestion({int? index}) {
    final nextPage = controller.page! + 1;
    final indexPage = index ?? nextPage.toInt();

    setState(() {
      question = widget.category.questions[indexPage];
    });
  }
}
