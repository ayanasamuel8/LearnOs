import '../entities/certificate.dart';
import '../repositories/course_repository.dart';
import '../../core/utils/result.dart';

class GetCertificates {
  const GetCertificates(this._repo);
  final CourseRepository _repo;
  Future<Result<List<Certificate>>> call() => _repo.getCertificates();
}
