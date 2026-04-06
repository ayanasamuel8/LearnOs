import '../entities/course.dart';
import '../repositories/course_repository.dart';
import '../../core/utils/result.dart';

class GetCourseById {
  const GetCourseById(this._repo);
  final CourseRepository _repo;
  Future<Result<Course>> call(String id) => _repo.getCourseById(id);
}
