import 'dart:math';
import '../mock/mock_courses.dart';
import '../mock/mock_lessons.dart';
import '../mock/mock_quizzes.dart';
import '../models/course_model.dart';
import '../models/lesson_model.dart';
import '../models/quiz_model.dart';
import 'course_remote_datasource.dart';

class CourseRemoteDataSourceMock implements CourseRemoteDataSource {
  static final _rng = Random();

  static Future<void> _delay() =>
      Future.delayed(Duration(milliseconds: 600 + _rng.nextInt(600)));

  @override
  Future<List<CourseModel>> getCourses() async {
    await _delay();
    return mockCoursesJson.map(CourseModel.fromJson).toList();
  }

  @override
  Future<CourseModel> getCourseById(String id) async {
    await _delay();
    final json = mockCoursesJson.firstWhere((c) => c['id'] == id);
    return CourseModel.fromJson(json);
  }

  @override
  Future<List<LessonModel>> getLessonsByCourse(String courseId) async {
    await _delay();
    return mockLessonsJson
        .where((l) => l['courseId'] == courseId)
        .map(LessonModel.fromJson)
        .toList();
  }

  @override
  Future<QuizModel> getQuizByLesson(String lessonId) async {
    await _delay();
    final json = mockQuizzesJson.firstWhere((q) => q['lessonId'] == lessonId);
    return QuizModel.fromJson(json);
  }
}
