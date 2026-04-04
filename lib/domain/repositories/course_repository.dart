import '../entities/course.dart';
import '../entities/lesson.dart';
import '../entities/quiz.dart';
import '../entities/app_notification.dart';
import '../entities/certificate.dart';
import '../../core/utils/result.dart';

abstract interface class CourseRepository {
  Future<Result<List<Course>>> getCourses();
  Future<Result<Course>> getCourseById(String id);
  Future<Result<List<Course>>> getEnrolledCourses();
  Future<Result<void>> toggleEnroll(String courseId);
  Future<Result<void>> updateProgress(String courseId, double progress, int chapter);
  Future<Result<List<Lesson>>> getLessonsByCourse(String courseId);
  Future<Result<Quiz>> getQuizByLesson(String lessonId);
  Future<Result<List<AppNotification>>> getNotifications();
  Future<Result<void>> markNotificationRead(String notificationId);
  Future<Result<void>> markAllNotificationsRead();
  Future<Result<List<Certificate>>> getCertificates();
}
