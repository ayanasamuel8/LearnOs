import '../../domain/entities/course.dart';

class CourseModel extends Course {
  const CourseModel({
    required super.id,
    required super.title,
    required super.instructor,
    required super.instructorAvatar,
    required super.instructorFollowers,
    required super.rating,
    required super.studentsCount,
    required super.durationHours,
    required super.level,
    required super.language,
    required super.price,
    super.originalPrice,
    required super.badge,
    required super.enrolled,
    required super.progress,
    required super.currentChapter,
    required super.totalChapters,
    required super.description,
    required super.whatYouLearn,
    required super.thumbnailGradientIndex,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) => CourseModel(
        id: json['id'] as String,
        title: json['title'] as String,
        instructor: json['instructor'] as String,
        instructorAvatar: json['instructorAvatar'] as String,
        instructorFollowers: json['instructorFollowers'] as int? ?? 0,
        rating: (json['rating'] as num).toDouble(),
        studentsCount: json['studentsCount'] as int,
        durationHours: json['durationHours'] as int,
        level: _levelFromString(json['level'] as String),
        language: json['language'] as String,
        price: (json['price'] as num).toDouble(),
        originalPrice: json['originalPrice'] != null
            ? (json['originalPrice'] as num).toDouble()
            : null,
        badge: _badgeFromString(json['badge'] as String),
        enrolled: json['enrolled'] as bool,
        progress: (json['progress'] as num).toDouble(),
        currentChapter: json['currentChapter'] as int,
        totalChapters: json['totalChapters'] as int,
        description: json['description'] as String,
        whatYouLearn: (json['whatYouLearn'] as List).cast<String>(),
        thumbnailGradientIndex: json['thumbnailGradientIndex'] as int,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'instructor': instructor,
        'instructorAvatar': instructorAvatar,
        'instructorFollowers': instructorFollowers,
        'rating': rating,
        'studentsCount': studentsCount,
        'durationHours': durationHours,
        'level': level.name,
        'language': language,
        'price': price,
        'originalPrice': originalPrice,
        'badge': badge.name,
        'enrolled': enrolled,
        'progress': progress,
        'currentChapter': currentChapter,
        'totalChapters': totalChapters,
        'description': description,
        'whatYouLearn': whatYouLearn,
        'thumbnailGradientIndex': thumbnailGradientIndex,
      };

  Course toEntity() => Course(
        id: id,
        title: title,
        instructor: instructor,
        instructorAvatar: instructorAvatar,
        instructorFollowers: instructorFollowers,
        rating: rating,
        studentsCount: studentsCount,
        durationHours: durationHours,
        level: level,
        language: language,
        price: price,
        originalPrice: originalPrice,
        badge: badge,
        enrolled: enrolled,
        progress: progress,
        currentChapter: currentChapter,
        totalChapters: totalChapters,
        description: description,
        whatYouLearn: whatYouLearn,
        thumbnailGradientIndex: thumbnailGradientIndex,
      );

  static CourseLevel _levelFromString(String s) => switch (s) {
        'beginner' => CourseLevel.beginner,
        'intermediate' => CourseLevel.intermediate,
        _ => CourseLevel.advanced,
      };

  static CourseBadge _badgeFromString(String s) => switch (s) {
        'bestseller' => CourseBadge.bestseller,
        'free' => CourseBadge.free,
        'quiz' => CourseBadge.quiz,
        _ => CourseBadge.none,
      };
}
