import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:html_unescape/html_unescape.dart';
import '../components/quiz_option.dart';

class Quiz extends StatefulWidget {
  @override
  _QuizState createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List? questions;
  late String currentTitle;
  late String currentCorrectAnswer;
  late List<dynamic> currentAnswers;
  late int corrects;
  late int currentQuestion;
  int? selectedAnswer;
  late DateTime now;

  @override
  void initState() {
    super.initState();
    now = DateTime.now();
    corrects = 0;
    currentQuestion = 0;
    selectedAnswer = null;
    getQuestions();
  }

  void getQuestions() async {
    final response = await rootBundle.loadString('lib/7_Dart_Quize_UIroutes_roq/assets/Files/DartQuiz_Questions_roq.json');
    Map data = json.decode(response);
    List answers = [data['results'][0]['correct_answer']] +
        data['results'][0]['incorrect_answers'];

    setState(() {
      questions = data['results'];
      currentTitle = data['results'][0]['question'];
      currentCorrectAnswer = data['results'][0]['correct_answer'];
      currentAnswers = answers..shuffle();
    });
  }

  void verifyAndNext(BuildContext context) {
    if (selectedAnswer == null) return;
    String textSelectAnswer = currentAnswers[selectedAnswer!];
    if (textSelectAnswer == currentCorrectAnswer) {
      corrects++;
    }
    nextQuestion(context);
  }

  void nextQuestion(BuildContext context) {
    if (currentQuestion + 1 < questions!.length) {
      List answers = [
        questions![currentQuestion + 1]['correct_answer'],
        ...questions![currentQuestion + 1]['incorrect_answers']
      ];
      setState(() {
        currentQuestion++;
        currentTitle = questions![currentQuestion]['question'];
        currentCorrectAnswer = questions![currentQuestion]['correct_answer'];
        currentAnswers = answers..shuffle();
        selectedAnswer = null;
      });
    } else {
      Navigator.pushReplacementNamed(context, 'result', arguments: {
        'corrects': corrects,
        'start_at': now,
        'list_length': questions!.length,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: (questions != null)
            ? Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(Icons.close, color: Colors.white, size: 32),
                    onPressed: () => Navigator.pushReplacementNamed(context, 'userInfo'),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Question ${currentQuestion + 1}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      )),
                  Text('/${questions!.length}',
                      style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey[400])),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  HtmlUnescape().convert(currentTitle),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(color: Colors.white),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: currentAnswers.length + 1,
                  itemBuilder: (context, index) {
                    if (index == currentAnswers.length) {
                      return GestureDetector(
                        onTap: () => verifyAndNext(context),
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: selectedAnswer == null
                                ? Colors.grey
                                : theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(180),
                          ),
                          child: Text(
                            'Next',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      );
                    }

                    String answer = currentAnswers[index];
                    return GestureDetector(
                      onTap: () => setState(() => selectedAnswer = index),
                      child: QuizOption(
                        index: index,
                        selectedAnswer: selectedAnswer ?? -1,
                        answer: answer,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        )
            : Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(theme.primaryColor),
          ),
        ),
      ),
    );
  }
}
