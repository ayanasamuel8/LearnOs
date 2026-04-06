import '../entities/lesson.dart';
import '../repositories/course_repository.dart';
import '../../core/utils/result.dart';

class GetLessonsByCourse {
  const GetLessonsByCourse(this._repo);
  final CourseRepository _repo;
  Future<Result<List<Lesson>>> call(String courseId) => _repo.getLessonsByCourse(courseId);
}
