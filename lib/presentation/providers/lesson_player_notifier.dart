import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/course_providers.dart';
import '../../core/utils/result.dart';
import '../../domain/entities/lesson.dart';

class LessonPlayerState {
  const LessonPlayerState({
    required this.lessons,
    required this.currentIndex,
    required this.isPlaying,
    required this.positionSeconds,
    required this.durationSeconds,
    required this.speed,
  });

  final List<Lesson> lessons;
  final int currentIndex;
  final bool isPlaying;
  final int positionSeconds;
  final int durationSeconds;
  final double speed;

  Lesson? get currentLesson =>
      lessons.isEmpty ? null : lessons[currentIndex.clamp(0, lessons.length - 1)];

  double get progress =>
      durationSeconds == 0 ? 0 : positionSeconds / durationSeconds;

  LessonPlayerState copyWith({
    List<Lesson>? lessons,
    int? currentIndex,
    bool? isPlaying,
    int? positionSeconds,
    int? durationSeconds,
    double? speed,
  }) =>
      LessonPlayerState(
        lessons: lessons ?? this.lessons,
        currentIndex: currentIndex ?? this.currentIndex,
        isPlaying: isPlaying ?? this.isPlaying,
        positionSeconds: positionSeconds ?? this.positionSeconds,
        durationSeconds: durationSeconds ?? this.durationSeconds,
        speed: speed ?? this.speed,
      );
}

class LessonPlayerNotifier extends FamilyAsyncNotifier<LessonPlayerState, String> {
  @override
  Future<LessonPlayerState> build(String courseId) async {
    final result = await ref.read(getLessonsByCourseUseCaseProvider)(courseId);
    final lessons = result.when(success: (d) => d, failure: (e) => throw Exception(e));
    final currentIndex = lessons.indexWhere((l) => l.state == LessonState.playing);
    final index = currentIndex < 0 ? 0 : currentIndex;
    return LessonPlayerState(
      lessons: lessons,
      currentIndex: index,
      isPlaying: false,
      positionSeconds: 0,
      durationSeconds: lessons.isEmpty ? 0 : lessons[index].durationSeconds,
      speed: 1.0,
    );
  }

  void togglePlay() {
    state = state.whenData((s) => s.copyWith(isPlaying: !s.isPlaying));
  }

  void seek(double fraction) {
    state = state.whenData((s) => s.copyWith(
          positionSeconds: (s.durationSeconds * fraction).round(),
        ));
  }

  void nextLesson() {
    state = state.whenData((s) {
      if (s.currentIndex >= s.lessons.length - 1) return s;
      final next = s.currentIndex + 1;
      return s.copyWith(
        currentIndex: next,
        isPlaying: true,
        positionSeconds: 0,
        durationSeconds: s.lessons[next].durationSeconds,
      );
    });
  }

  void previousLesson() {
    state = state.whenData((s) {
      if (s.currentIndex <= 0) return s;
      final prev = s.currentIndex - 1;
      return s.copyWith(
        currentIndex: prev,
        isPlaying: true,
        positionSeconds: 0,
        durationSeconds: s.lessons[prev].durationSeconds,
      );
    });
  }

  void cycleSpeed() {
    state = state.whenData((s) {
      final speeds = [1.0, 1.25, 1.5, 1.75, 2.0];
      final idx = speeds.indexOf(s.speed);
      return s.copyWith(speed: speeds[(idx + 1) % speeds.length]);
    });
  }

  void selectLesson(int index) {
    state = state.whenData((s) {
      if (s.lessons[index].state == LessonState.locked) return s;
      return s.copyWith(
        currentIndex: index,
        isPlaying: true,
        positionSeconds: 0,
        durationSeconds: s.lessons[index].durationSeconds,
      );
    });
  }
}

final lessonPlayerNotifierProvider =
    AsyncNotifierProviderFamily<LessonPlayerNotifier, LessonPlayerState, String>(
        LessonPlayerNotifier.new);
