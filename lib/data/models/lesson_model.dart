import '../../domain/entities/lesson.dart';

class LessonModel extends Lesson {
  const LessonModel({
    required super.id,
    required super.courseId,
    required super.chapterIndex,
    required super.title,
    required super.durationSeconds,
    required super.state,
    super.videoUrl,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) => LessonModel(
        id: json['id'] as String,
        courseId: json['courseId'] as String,
        chapterIndex: json['chapterIndex'] as int,
        title: json['title'] as String,
        durationSeconds: json['durationSeconds'] as int,
        state: _stateFromString(json['state'] as String),
        videoUrl: json['videoUrl'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'courseId': courseId,
        'chapterIndex': chapterIndex,
        'title': title,
        'durationSeconds': durationSeconds,
        'state': state.name,
        'videoUrl': videoUrl,
      };

  static LessonState _stateFromString(String s) => switch (s) {
        'done' => LessonState.done,
        'playing' => LessonState.playing,
        _ => LessonState.locked,
      };
}
