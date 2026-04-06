import '../entities/course.dart';
import '../repositories/course_repository.dart';
import '../../core/utils/result.dart';

class GetEnrolledCourses {
  const GetEnrolledCourses(this._repo);
  final CourseRepository _repo;
  Future<Result<List<Course>>> call() => _repo.getEnrolledCourses();
}
