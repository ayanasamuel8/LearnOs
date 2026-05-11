import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/course_providers.dart';
import '../../core/utils/result.dart';
import '../../domain/entities/quiz.dart';

enum QuizStatus { answering, submitted, results }

class QuizState {
  const QuizState({
    required this.quiz,
    required this.currentIndex,
    required this.selectedAnswer,
    required this.answers,
    required this.status,
    required this.timeRemaining,
  });

  final Quiz quiz;
  final int currentIndex;
  final int? selectedAnswer;
  final Map<int, int> answers;
  final QuizStatus status;
  final int timeRemaining;

  QuizQuestion get currentQuestion => quiz.questions[currentIndex];
  bool get isLastQuestion => currentIndex == quiz.questions.length - 1;

  int get score {
    var correct = 0;
    for (final entry in answers.entries) {
      if (quiz.questions[entry.key].correctIndex == entry.value) correct++;
    }
    return correct;
  }

  int get percentage => ((score / quiz.questions.length) * 100).round();

  QuizState copyWith({
    int? currentIndex,
    int? selectedAnswer,
    Map<int, int>? answers,
    QuizStatus? status,
    int? timeRemaining,
    bool clearSelected = false,
  }) =>
      QuizState(
        quiz: quiz,
        currentIndex: currentIndex ?? this.currentIndex,
        selectedAnswer: clearSelected ? null : (selectedAnswer ?? this.selectedAnswer),
        answers: answers ?? this.answers,
        status: status ?? this.status,
        timeRemaining: timeRemaining ?? this.timeRemaining,
      );
}

class QuizNotifier extends FamilyAsyncNotifier<QuizState, String> {
  @override
  Future<QuizState> build(String lessonId) async {
    final result = await ref.read(getQuizByLessonUseCaseProvider)(lessonId);
    final quiz = result.when(success: (d) => d, failure: (e) => throw Exception(e));
    return QuizState(
      quiz: quiz,
      currentIndex: 0,
      selectedAnswer: null,
      answers: {},
      status: QuizStatus.answering,
      timeRemaining: quiz.timeLimitSeconds,
    );
  }

  void selectAnswer(int index) {
    state = state.whenData((s) {
      if (s.status != QuizStatus.answering) return s;
      return s.copyWith(selectedAnswer: index);
    });
  }

  void submitAnswer() {
    state = state.whenData((s) {
      if (s.selectedAnswer == null) return s;
      final newAnswers = {...s.answers, s.currentIndex: s.selectedAnswer!};

      if (s.isLastQuestion) {
        return s.copyWith(answers: newAnswers, status: QuizStatus.results);
      }
      return s.copyWith(
        answers: newAnswers,
        currentIndex: s.currentIndex + 1,
        status: QuizStatus.answering,
        clearSelected: true,
      );
    });
  }

  void tickTimer() {
    state = state.whenData((s) {
      if (s.status == QuizStatus.results) return s;
      if (s.timeRemaining <= 0) return s.copyWith(status: QuizStatus.results);
      return s.copyWith(timeRemaining: s.timeRemaining - 1);
    });
  }

  void restart() {
    state = state.whenData((s) => QuizState(
          quiz: s.quiz,
          currentIndex: 0,
          selectedAnswer: null,
          answers: {},
          status: QuizStatus.answering,
          timeRemaining: s.quiz.timeLimitSeconds,
        ));
  }
}

final quizNotifierProvider =
    AsyncNotifierProviderFamily<QuizNotifier, QuizState, String>(QuizNotifier.new);
