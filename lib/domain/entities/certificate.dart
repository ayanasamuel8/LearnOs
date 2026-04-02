import 'package:equatable/equatable.dart';

class Certificate extends Equatable {
  const Certificate({
    required this.id,
    required this.courseId,
    required this.courseTitle,
    required this.instructor,
    required this.studentName,
    required this.completedAt,
    required this.durationHours,
    required this.quizScore,
    required this.level,
    required this.gradientIndex,
  });

  final String id;
  final String courseId;
  final String courseTitle;
  final String instructor;
  final String studentName;
  final DateTime completedAt;
  final int durationHours;
  final int quizScore;
  final String level;
  final int gradientIndex;

  @override
  List<Object?> get props => [id, courseId, studentName, completedAt];
}
