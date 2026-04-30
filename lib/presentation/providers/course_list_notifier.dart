import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/course_providers.dart';
import '../../core/utils/result.dart';
import '../../domain/entities/course.dart';

class CourseListNotifier extends AsyncNotifier<List<Course>> {
  @override
  Future<List<Course>> build() async {
    final result = await ref.read(getCourseListUseCaseProvider)();
    return result.when(success: (d) => d, failure: (e) => throw Exception(e));
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(build);
  }

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      await refresh();
      return;
    }
    final q = query.toLowerCase();
    state = state.whenData(
      (courses) => courses
          .where((c) =>
              c.title.toLowerCase().contains(q) ||
              c.instructor.toLowerCase().contains(q))
          .toList(),
    );
  }
}

final courseListNotifierProvider =
    AsyncNotifierProvider<CourseListNotifier, List<Course>>(CourseListNotifier.new);
