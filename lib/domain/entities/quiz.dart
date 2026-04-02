import 'package:equatable/equatable.dart';

class QuizQuestion extends Equatable {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;

  @override
  List<Object?> get props => [id, question, options, correctIndex];
}

class Quiz extends Equatable {
  const Quiz({
    required this.id,
    required this.courseId,
    required this.lessonId,
    required this.title,
    required this.questions,
    required this.timeLimitSeconds,
  });

  final String id;
  final String courseId;
  final String lessonId;
  final String title;
  final List<QuizQuestion> questions;
  final int timeLimitSeconds;

  @override
  List<Object?> get props => [id, courseId, lessonId, title, questions];
}
