import '../entities/quiz.dart';
import '../repositories/course_repository.dart';
import '../../core/utils/result.dart';

class GetQuizByLesson {
  const GetQuizByLesson(this._repo);
  final CourseRepository _repo;
  Future<Result<Quiz>> call(String lessonId) => _repo.getQuizByLesson(lessonId);
}
