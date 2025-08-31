import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:quizapp/bloc/quiz/quiz_bloc.dart';
// import 'package:quizapp/data/model/question.dart';
// import 'package:quizapp/data/repositories/quiz_repository.dart';
// import 'package:quizapp/presentation/quiz/result_screen.dart';
// import 'package:quizapp/widgets/quiz_option.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/bloc/quiz/quiz_bloc.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/repositories/quiz_repository.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/presentation/quiz/result_screen.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/widgets/quiz_option.dart';

class QuizScreen extends StatefulWidget {
  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final categoryId = args['categoryId'] as int;
    final difficulty = args['difficulty'] as String;
    
    return BlocProvider(
      create: (context) => QuizBloc(
        quizRepository: QuizRepository(),
      )..add(LoadQuestions(categoryId, difficulty)),
      child: Scaffold(
        appBar: AppBar(title: Text('Quiz')),
        body: BlocConsumer<QuizBloc, QuizState>(
          listener: (context, state) {
            if (state is QuizCompleted) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => ResultScreen(
                    score: state.score,
                    total: state.total,
                    categoryId: state.categoryId,
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is QuizLoading) {
              return Center(child: CircularProgressIndicator());
            }
            
            if (state is QuizError) {
              return Center(child: Text(state.message));
            }
            
            if (state is QuizLoaded) {
              final question = state.questions[state.currentIndex];
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    LinearProgressIndicator(
                      value: (state.currentIndex + 1) / state.questions.length,
                    ),
                    SizedBox(height: 20),
                    Text(
                      question.question,
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 30),
                    ...List.generate(4, (index) {
                      return QuizOption(
                        text: question.options[index],
                        isSelected: question.selectedAnswer == index,
                        onTap: () => context.read<QuizBloc>().add(
                          AnswerQuestion(
                            state.currentIndex,
                            index,
                          ),
                        ),
                      );
                    }),
                    Spacer(),
                    if (state.currentIndex < state.questions.length - 1)
                      ElevatedButton(
                        onPressed: () => context.read<QuizBloc>().add(NextQuestion()),
                        child: Text('Next Question'),
                      )
                    else
                      ElevatedButton(
                        onPressed: () {
                          final score = state.questions
                              .where((q) => q.selectedAnswer == q.correctOption)
                              .length;
                          context.read<QuizBloc>().add(
                            SubmitQuiz(
                              userId: 1, // Replace with actual user ID
                              score: score,
                            ),
                          );
                        },
                        child: Text('Finish Quiz'),
                      ),
                  ],
                ),
              );
            }
            
            return Center(child: Text('Start a quiz'));
          },
        ),
      ),
    );
  }
}