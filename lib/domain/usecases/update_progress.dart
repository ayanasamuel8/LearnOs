import '../repositories/course_repository.dart';
import '../../core/utils/result.dart';

class UpdateProgress {
  const UpdateProgress(this._repo);
  final CourseRepository _repo;
  Future<Result<void>> call(String courseId, double progress, int chapter) =>
      _repo.updateProgress(courseId, progress, chapter);
}
