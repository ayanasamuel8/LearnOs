import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/course_local_datasource_hive.dart';
import '../../data/datasources/course_remote_datasource_mock.dart';
import '../../data/repositories/course_repository_impl.dart';
import '../../domain/repositories/course_repository.dart';
import '../../domain/usecases/get_courses.dart';
import '../../domain/usecases/get_course_by_id.dart';
import '../../domain/usecases/get_enrolled_courses.dart';
import '../../domain/usecases/toggle_enroll.dart';
import '../../domain/usecases/update_progress.dart';
import '../../domain/usecases/get_lessons_by_course.dart';
import '../../domain/usecases/get_quiz_by_lesson.dart';
import '../../domain/usecases/get_notifications.dart';
import '../../domain/usecases/get_certificates.dart';

final courseRemoteDataSourceProvider = Provider((_) => CourseRemoteDataSourceMock());

final courseLocalDataSourceProvider = Provider((_) => CourseLocalDataSourceHive());

final courseRepositoryProvider = Provider<CourseRepository>((ref) => CourseRepositoryImpl(
      remote: ref.read(courseRemoteDataSourceProvider),
      local: ref.read(courseLocalDataSourceProvider),
    ));

final getCourseListUseCaseProvider =
    Provider((ref) => GetCourses(ref.read(courseRepositoryProvider)));

final getCourseByIdUseCaseProvider =
    Provider((ref) => GetCourseById(ref.read(courseRepositoryProvider)));

final getEnrolledCoursesUseCaseProvider =
    Provider((ref) => GetEnrolledCourses(ref.read(courseRepositoryProvider)));

final toggleEnrollUseCaseProvider =
    Provider((ref) => ToggleEnroll(ref.read(courseRepositoryProvider)));

final updateProgressUseCaseProvider =
    Provider((ref) => UpdateProgress(ref.read(courseRepositoryProvider)));

final getLessonsByCourseUseCaseProvider =
    Provider((ref) => GetLessonsByCourse(ref.read(courseRepositoryProvider)));

final getQuizByLessonUseCaseProvider =
    Provider((ref) => GetQuizByLesson(ref.read(courseRepositoryProvider)));

final getNotificationsUseCaseProvider =
    Provider((ref) => GetNotifications(ref.read(courseRepositoryProvider)));

final getCertificatesUseCaseProvider =
    Provider((ref) => GetCertificates(ref.read(courseRepositoryProvider)));
