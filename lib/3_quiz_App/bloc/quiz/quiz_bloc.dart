import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/question.dart'; // Add this import
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/repositories/quiz_repository.dart';

part 'quiz_event.dart';
part 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final QuizRepository quizRepository;

  QuizBloc({required this.quizRepository}) : super(QuizInitial()) {
    on<LoadQuestions>(_onLoadQuestions);
    on<AnswerQuestion>(_onAnswerQuestion);
    on<NextQuestion>(_onNextQuestion);
    on<SubmitQuiz>(_onSubmitQuiz);
  }

  Future<void> _onLoadQuestions(
      LoadQuestions event,
      Emitter<QuizState> emit,
      ) async {
    emit(QuizLoading());
    try {
      final questions = await quizRepository.getQuestions(
          event.categoryId,
          event.difficulty
      );
      emit(QuizLoaded(
        questions: questions,
        categoryId: event.categoryId,
        difficulty: event.difficulty,
      ));
    } catch (e) {
      emit(QuizError(e.toString()));
    }
  }

  void _onAnswerQuestion(
      AnswerQuestion event,
      Emitter<QuizState> emit,
      ) {
    if (state is QuizLoaded) {
      final state = this.state as QuizLoaded;
      final updatedQuestions = List<Question>.from(state.questions);
      updatedQuestions[event.questionIndex] = updatedQuestions[event.questionIndex]
          .copyWith(selectedAnswer: event.answerIndex);

      emit(state.copyWith(
        questions: updatedQuestions,
        currentIndex: event.questionIndex + 1,
      ));
    }
  }

  void _onNextQuestion(
      NextQuestion event,
      Emitter<QuizState> emit,
      ) {
    if (state is QuizLoaded) {
      final state = this.state as QuizLoaded;
      emit(state.copyWith(currentIndex: state.currentIndex + 1));
    }
  }

  Future<void> _onSubmitQuiz(
      SubmitQuiz event,
      Emitter<QuizState> emit,
      ) async {
    if (state is QuizLoaded) {
      final state = this.state as QuizLoaded;
      try {
        await quizRepository.saveScore(
          event.userId,
          state.categoryId,
          event.score,
          state.questions.length,
          state.difficulty,
        );
        emit(QuizCompleted(
          score: event.score,
          total: state.questions.length,
          categoryId: state.categoryId,
        ));
      } catch (e) {
        emit(QuizError('Failed to save score: $e'));
      }
    }
  }
}