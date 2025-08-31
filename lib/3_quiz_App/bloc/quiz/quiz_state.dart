part of 'quiz_bloc.dart';

abstract class QuizState extends Equatable {
  const QuizState();
  
  @override
  List<Object> get props => [];
}

class QuizInitial extends QuizState {}

class QuizLoading extends QuizState {}

class QuizLoaded extends QuizState {
  final List<Question> questions;
  final int currentIndex;
  final int categoryId;
  final String difficulty;
  
  QuizLoaded({
    required this.questions,
    this.currentIndex = 0,
    required this.categoryId,
    required this.difficulty,
  });
  
  QuizLoaded copyWith({
    List<Question>? questions,
    int? currentIndex,
    int? categoryId,
    String? difficulty,
  }) {
    return QuizLoaded(
      questions: questions ?? this.questions,
      currentIndex: currentIndex ?? this.currentIndex,
      categoryId: categoryId ?? this.categoryId,
      difficulty: difficulty ?? this.difficulty,
    );
  }
  
  @override
  List<Object> get props => [questions, currentIndex, categoryId, difficulty];
}

class QuizCompleted extends QuizState {
  final int score;
  final int total;
  final int categoryId;
  
  QuizCompleted({
    required this.score,
    required this.total,
    required this.categoryId,
  });
  
  @override
  List<Object> get props => [score, total, categoryId];
}

class QuizError extends QuizState {
  final String message;
  
  QuizError(this.message);
  
  @override
  List<Object> get props => [message];
}