import '../entities/app_notification.dart';
import '../repositories/course_repository.dart';
import '../../core/utils/result.dart';

class GetNotifications {
  const GetNotifications(this._repo);
  final CourseRepository _repo;
  Future<Result<List<AppNotification>>> call() => _repo.getNotifications();
}
