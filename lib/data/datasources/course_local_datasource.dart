import '../models/course_model.dart';

abstract interface class CourseLocalDataSource {
  Future<List<CourseModel>?> getCachedCourses();
  Future<void> cacheCourses(List<CourseModel> courses);
  Future<void> updateCourseEnrollment(String courseId, bool enrolled);
  Future<void> updateCourseProgress(String courseId, double progress, int chapter);
}
