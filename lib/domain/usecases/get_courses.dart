import '../entities/course.dart';
import '../repositories/course_repository.dart';
import '../../core/utils/result.dart';

class GetCourses {
  const GetCourses(this._repo);
  final CourseRepository _repo;
  Future<Result<List<Course>>> call() => _repo.getCourses();
}
