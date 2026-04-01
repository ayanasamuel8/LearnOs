import 'package:equatable/equatable.dart';

enum LessonState { done, playing, locked }

class Lesson extends Equatable {
  const Lesson({
    required this.id,
    required this.courseId,
    required this.chapterIndex,
    required this.title,
    required this.durationSeconds,
    required this.state,
    this.videoUrl = '',
  });

  final String id;
  final String courseId;
  final int chapterIndex;
  final String title;
  final int durationSeconds;
  final LessonState state;
  final String videoUrl;

  String get durationLabel {
    final m = durationSeconds ~/ 60;
    final s = durationSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  Lesson copyWith({LessonState? state}) => Lesson(
        id: id,
        courseId: courseId,
        chapterIndex: chapterIndex,
        title: title,
        durationSeconds: durationSeconds,
        state: state ?? this.state,
        videoUrl: videoUrl,
      );

  @override
  List<Object?> get props => [id, courseId, chapterIndex, title, durationSeconds, state];
}
