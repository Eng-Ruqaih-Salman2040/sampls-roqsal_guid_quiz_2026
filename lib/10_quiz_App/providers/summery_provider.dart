import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:roqsal_guid_quiz_2026/10_quiz_App/data/questions_list.dart';
import 'package:roqsal_guid_quiz_2026/10_quiz_App/providers/selectedanswers_provider.dart';

final summaryProvider = Provider((ref) {
final selectedAnswers = ref.watch(selectedAnswersProvider);
 List<Map<String, Object>> summery = [];
    for (int i = 0; i < selectedAnswers.length; i++) {
      summery.add({
        'Question_index': i,
        'Question': questionslist[i].text,
        'Correct_Answers': questionslist[i].answers[0],
        'selected_ANswer': selectedAnswers[i],
      });
    }

    return summery;


});