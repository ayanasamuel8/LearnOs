import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/course_providers.dart';
import '../../core/utils/result.dart';
import '../../domain/entities/course.dart';
import 'course_list_notifier.dart';

class CourseDetailNotifier extends FamilyAsyncNotifier<Course, String> {
  @override
  Future<Course> build(String courseId) async {
    final result = await ref.read(getCourseByIdUseCaseProvider)(courseId);
    return result.when(success: (d) => d, failure: (e) => throw Exception(e));
  }

  Future<void> enroll() async {
    final course = state.valueOrNull;
    if (course == null) return;
    final result = await ref.read(toggleEnrollUseCaseProvider)(course.id);
    if (result is Success) {
      state = AsyncData(course.copyWith(enrolled: !course.enrolled));
      ref.invalidate(courseListNotifierProvider);
    }
  }
}

final courseDetailNotifierProvider =
    AsyncNotifierProviderFamily<CourseDetailNotifier, Course, String>(
        CourseDetailNotifier.new);
