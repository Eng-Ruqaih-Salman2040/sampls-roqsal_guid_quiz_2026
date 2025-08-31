part of 'quiz_bloc.dart';

abstract class QuizEvent extends Equatable {
  const QuizEvent();
  
  @override
  List<Object> get props => [];
}

class LoadQuestions extends QuizEvent {
  final int categoryId;
  final String difficulty;
  
  LoadQuestions(this.categoryId, this.difficulty);
  
  @override
  List<Object> get props => [categoryId, difficulty];
}

class AnswerQuestion extends QuizEvent {
  final int questionIndex;
  final int answerIndex;
  
  AnswerQuestion(this.questionIndex, this.answerIndex);
  
  @override
  List<Object> get props => [questionIndex, answerIndex];
}

class NextQuestion extends QuizEvent {}

class SubmitQuiz extends QuizEvent {
  final int userId;
  final int score;
  
  SubmitQuiz({required this.userId, required this.score});
  
  @override
  List<Object> get props => [userId, score];
}