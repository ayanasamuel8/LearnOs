import 'package:equatable/equatable.dart';

enum CourseLevel { beginner, intermediate, advanced }

enum CourseBadge { bestseller, free, quiz, none }

class Course extends Equatable {
  const Course({
    required this.id,
    required this.title,
    required this.instructor,
    required this.instructorAvatar,
    required this.rating,
    required this.studentsCount,
    required this.durationHours,
    required this.level,
    required this.language,
    required this.price,
    this.originalPrice,
    required this.badge,
    required this.enrolled,
    required this.progress,
    required this.currentChapter,
    required this.totalChapters,
    required this.description,
    required this.whatYouLearn,
    required this.thumbnailGradientIndex,
    this.instructorFollowers = 0,
  });

  final String id;
  final String title;
  final String instructor;
  final String instructorAvatar;
  final double rating;
  final int studentsCount;
  final int durationHours;
  final CourseLevel level;
  final String language;
  final double price;
  final double? originalPrice;
  final CourseBadge badge;
  final bool enrolled;
  final double progress;
  final int currentChapter;
  final int totalChapters;
  final String description;
  final List<String> whatYouLearn;
  final int thumbnailGradientIndex;
  final int instructorFollowers;

  bool get isFree => price == 0;

  String get levelLabel => switch (level) {
        CourseLevel.beginner => 'Beg',
        CourseLevel.intermediate => 'Int',
        CourseLevel.advanced => 'Adv',
      };

  String get progressLabel => '${(progress * 100).round()}%';

  Course copyWith({
    bool? enrolled,
    double? progress,
    int? currentChapter,
  }) =>
      Course(
        id: id,
        title: title,
        instructor: instructor,
        instructorAvatar: instructorAvatar,
        rating: rating,
        studentsCount: studentsCount,
        durationHours: durationHours,
        level: level,
        language: language,
        price: price,
        originalPrice: originalPrice,
        badge: badge,
        enrolled: enrolled ?? this.enrolled,
        progress: progress ?? this.progress,
        currentChapter: currentChapter ?? this.currentChapter,
        totalChapters: totalChapters,
        description: description,
        whatYouLearn: whatYouLearn,
        thumbnailGradientIndex: thumbnailGradientIndex,
        instructorFollowers: instructorFollowers,
      );

  @override
  List<Object?> get props => [
        id, title, instructor, rating, studentsCount, durationHours,
        level, language, price, originalPrice, badge, enrolled, progress,
        currentChapter, totalChapters,
      ];
}
