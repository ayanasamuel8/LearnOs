import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/course_model.dart';
import 'course_local_datasource.dart';

class CourseLocalDataSourceHive implements CourseLocalDataSource {
  static const _boxName = 'learnos_courses';
  static const _key = 'courses_cache';

  Future<Box> get _box async => Hive.openBox(_boxName);

  @override
  Future<List<CourseModel>?> getCachedCourses() async {
    final box = await _box;
    final raw = box.get(_key) as String?;
    if (raw == null) return null;
    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    return list.map(CourseModel.fromJson).toList();
  }

  @override
  Future<void> cacheCourses(List<CourseModel> courses) async {
    final box = await _box;
    await box.put(_key, jsonEncode(courses.map((c) => c.toJson()).toList()));
  }

  @override
  Future<void> updateCourseEnrollment(String courseId, bool enrolled) async {
    final cached = await getCachedCourses();
    if (cached == null) return;
    final updated = cached.map((c) {
      if (c.id != courseId) return c;
      return CourseModel.fromJson({...c.toJson(), 'enrolled': enrolled});
    }).toList();
    await cacheCourses(updated);
  }

  @override
  Future<void> updateCourseProgress(String courseId, double progress, int chapter) async {
    final cached = await getCachedCourses();
    if (cached == null) return;
    final updated = cached.map((c) {
      if (c.id != courseId) return c;
      return CourseModel.fromJson({...c.toJson(), 'progress': progress, 'currentChapter': chapter});
    }).toList();
    await cacheCourses(updated);
  }
}
