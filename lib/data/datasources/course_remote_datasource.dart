import '../models/course_model.dart';
import '../models/lesson_model.dart';
import '../models/quiz_model.dart';

abstract interface class CourseRemoteDataSource {
  Future<List<CourseModel>> getCourses();
  Future<CourseModel> getCourseById(String id);
  Future<List<LessonModel>> getLessonsByCourse(String courseId);
  Future<QuizModel> getQuizByLesson(String lessonId);
}
