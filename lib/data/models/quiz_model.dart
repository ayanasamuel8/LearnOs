import '../../domain/entities/quiz.dart';

class QuizModel {
  const QuizModel({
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

  factory QuizModel.fromJson(Map<String, dynamic> json) => QuizModel(
        id: json['id'] as String,
        courseId: json['courseId'] as String,
        lessonId: json['lessonId'] as String,
        title: json['title'] as String,
        timeLimitSeconds: json['timeLimitSeconds'] as int,
        questions: (json['questions'] as List)
            .map((q) => QuizQuestion(
                  id: q['id'] as String,
                  question: q['question'] as String,
                  options: (q['options'] as List).cast<String>(),
                  correctIndex: q['correctIndex'] as int,
                ))
            .toList(),
      );

  Quiz toEntity() => Quiz(
        id: id,
        courseId: courseId,
        lessonId: lessonId,
        title: title,
        questions: questions,
        timeLimitSeconds: timeLimitSeconds,
      );
}
