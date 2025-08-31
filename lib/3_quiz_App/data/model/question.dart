class Question {
  final int id;
  final String question;
  final List<String> options;
  final int correctOption;
  final String difficulty;
  final int? selectedAnswer;

  Question({
    required this.id,
    required this.question,
    required this.options,
    required this.correctOption,
    required this.difficulty,
    this.selectedAnswer,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      question: json['question'],
      options: [
        json['option1'],
        json['option2'],
        json['option3'],
        json['option4'],
      ],
      correctOption: json['correct_option'],
      difficulty: json['difficulty'],
    );
  }

  Question copyWith({int? selectedAnswer}) {
    return Question(
      id: id,
      question: question,
      options: options,
      correctOption: correctOption,
      difficulty: difficulty,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
    );
  }
}