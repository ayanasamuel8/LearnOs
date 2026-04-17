import 'dart:math';
import '../../core/utils/result.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/entities/certificate.dart';
import '../../domain/entities/course.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/quiz.dart';
import '../../domain/repositories/course_repository.dart';
import '../datasources/course_local_datasource.dart';
import '../datasources/course_remote_datasource.dart';
import '../mock/mock_notifications.dart';

class CourseRepositoryImpl implements CourseRepository {
  CourseRepositoryImpl({
    required this.remote,
    required this.local,
  });

  final CourseRemoteDataSource remote;
  final CourseLocalDataSource local;

  @override
  Future<Result<List<Course>>> getCourses() async {
    try {
      final cached = await local.getCachedCourses();
      if (cached != null && cached.isNotEmpty) {
        _refreshInBackground();
        return Success(cached);
      }
      final models = await remote.getCourses();
      await local.cacheCourses(models);
      return Success(models);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  void _refreshInBackground() {
    remote.getCourses().then((models) => local.cacheCourses(models)).ignore();
  }

  @override
  Future<Result<Course>> getCourseById(String id) async {
    try {
      final cached = await local.getCachedCourses();
      if (cached != null) {
        final course = cached.where((c) => c.id == id).firstOrNull;
        if (course != null) return Success(course);
      }
      final model = await remote.getCourseById(id);
      return Success(model);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  @override
  Future<Result<List<Course>>> getEnrolledCourses() async {
    final result = await getCourses();
    return switch (result) {
      Success(:final data) => Success(data.where((c) => c.enrolled).toList()),
      Failure(:final error) => Failure(error),
    };
  }

  @override
  Future<Result<void>> toggleEnroll(String courseId) async {
    try {
      final cached = await local.getCachedCourses();
      final course = cached?.firstWhere((c) => c.id == courseId);
      final newEnrolled = !(course?.enrolled ?? false);
      await local.updateCourseEnrollment(courseId, newEnrolled);
      return const Success(null);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  @override
  Future<Result<void>> updateProgress(String courseId, double progress, int chapter) async {
    try {
      await local.updateCourseProgress(courseId, progress, chapter);
      return const Success(null);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  @override
  Future<Result<List<Lesson>>> getLessonsByCourse(String courseId) async {
    try {
      final models = await remote.getLessonsByCourse(courseId);
      return Success(models);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  @override
  Future<Result<Quiz>> getQuizByLesson(String lessonId) async {
    try {
      final model = await remote.getQuizByLesson(lessonId);
      return Success(model.toEntity());
    } catch (e) {
      return Failure(e.toString());
    }
  }

  // In-memory notification state for mock
  static final List<AppNotification> _notifCache = [];
  static bool _notifLoaded = false;

  @override
  Future<Result<List<AppNotification>>> getNotifications() async {
    try {
      if (!_notifLoaded) {
        final now = DateTime.now();
        _notifCache.addAll(mockNotificationsJson.map((n) => AppNotification(
              id: n['id'] as String,
              title: n['title'] as String,
              body: n['body'] as String,
              type: _typeFromString(n['type'] as String),
              timestamp: now.add(Duration(minutes: n['timestampOffset'] as int)),
              isRead: n['isRead'] as bool,
            )));
        _notifLoaded = true;
      }
      await Future.delayed(Duration(milliseconds: 300 + Random().nextInt(300)));
      return Success(List.unmodifiable(_notifCache));
    } catch (e) {
      return Failure(e.toString());
    }
  }

  @override
  Future<Result<void>> markNotificationRead(String notificationId) async {
    try {
      final idx = _notifCache.indexWhere((n) => n.id == notificationId);
      if (idx >= 0) _notifCache[idx] = _notifCache[idx].copyWith(isRead: true);
      return const Success(null);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  @override
  Future<Result<void>> markAllNotificationsRead() async {
    try {
      for (var i = 0; i < _notifCache.length; i++) {
        _notifCache[i] = _notifCache[i].copyWith(isRead: true);
      }
      return const Success(null);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  static final List<Certificate> _certs = [
    Certificate(
      id: 'cert_1',
      courseId: 'course_1',
      courseTitle: 'Advanced Flutter Development',
      instructor: 'John Doe',
      studentName: 'Ayana Johnson',
      completedAt: DateTime(2025, 6, 28),
      durationHours: 24,
      quizScore: 94,
      level: 'Adv',
      gradientIndex: 0,
    ),
    Certificate(
      id: 'cert_2',
      courseId: 'course_2',
      courseTitle: 'React Mastery',
      instructor: 'Sarah Chen',
      studentName: 'Ayana Johnson',
      completedAt: DateTime(2025, 3, 12),
      durationHours: 18,
      quizScore: 88,
      level: 'Int',
      gradientIndex: 1,
    ),
    Certificate(
      id: 'cert_3',
      courseId: 'course_3',
      courseTitle: 'UI/UX Fundamentals',
      instructor: 'Mike Ross',
      studentName: 'Ayana Johnson',
      completedAt: DateTime(2025, 1, 5),
      durationHours: 28,
      quizScore: 91,
      level: 'Beg',
      gradientIndex: 2,
    ),
  ];

  @override
  Future<Result<List<Certificate>>> getCertificates() async {
    await Future.delayed(Duration(milliseconds: 400 + Random().nextInt(200)));
    return Success(_certs);
  }

  static NotificationType _typeFromString(String s) => switch (s) {
        'lesson' => NotificationType.lesson,
        'quiz' => NotificationType.quiz,
        'certificate' => NotificationType.certificate,
        'reply' => NotificationType.reply,
        _ => NotificationType.live,
      };
}
