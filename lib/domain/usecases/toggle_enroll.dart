import '../repositories/course_repository.dart';
import '../../core/utils/result.dart';

class ToggleEnroll {
  const ToggleEnroll(this._repo);
  final CourseRepository _repo;
  Future<Result<void>> call(String courseId) => _repo.toggleEnroll(courseId);
}
