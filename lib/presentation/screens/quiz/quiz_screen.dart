import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/learnos_colors.dart';
import '../../providers/quiz_notifier.dart';
import '../../widgets/lo_buttons.dart';
import '../../widgets/lo_progress_bar.dart';
import '../../widgets/lo_shimmer.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key, required this.courseId, required this.lessonId});
  final String courseId;
  final String lessonId;

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      ref.read(quizNotifierProvider(widget.lessonId).notifier).tickTimer();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quizAsync = ref.watch(quizNotifierProvider(widget.lessonId));

    return Scaffold(
      backgroundColor: context.lc.surface,
      body: quizAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        error: (e, _) => LOErrorView(message: e.toString(), onRetry: () => ref.invalidate(quizNotifierProvider(widget.lessonId))),
        data: (state) => state.status == QuizStatus.results
            ? _ResultsView(state: state, lessonId: widget.lessonId)
            : _QuizView(state: state, lessonId: widget.lessonId),
      ),
    );
  }
}

class _QuizView extends ConsumerWidget {
  const _QuizView({required this.state, required this.lessonId});
  final QuizState state;
  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(quizNotifierProvider(lessonId).notifier);
    final q = state.currentQuestion;
    final total = state.quiz.questions.length;
    final progress = (state.currentIndex + 1) / total;
    final mins = state.timeRemaining ~/ 60;
    final secs = state.timeRemaining % 60;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress row
            Row(
              children: [
                GestureDetector(
                  onTap: () => context.pop(),
                  child: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text('Question ${state.currentIndex + 1} of $total',
                                  style: AppTextStyles.inter(12, FontWeight.w600)),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.accentTint12,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text('QUIZ', style: AppTextStyles.badge.copyWith(color: AppColors.accent)),
                              ),
                            ],
                          ),
                          Text(
                            '$mins:${secs.toString().padLeft(2, '0')}',
                            style: AppTextStyles.timer,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LOProgressBar(value: progress),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Question
            Text(q.question, style: AppTextStyles.titleLarge.copyWith(height: 1.45)),
            const SizedBox(height: 6),
            Text('Select the best answer', style: AppTextStyles.inter(12, FontWeight.w500, color: AppColors.textMuted)),
            const SizedBox(height: 20),

            // Options
            Expanded(
              child: ListView.separated(
                itemCount: q.options.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final isSelected = state.selectedAnswer == i;
                  final letter = String.fromCharCode(65 + i);
                  return GestureDetector(
                    onTap: () => notifier.selectAnswer(i),
                    child: AnimatedContainer(
                      duration: 200.ms,
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primaryTint20 : Colors.transparent,
                        border: Border.all(
                          color: isSelected ? AppColors.primary : AppColors.fieldBorder,
                          width: isSelected ? 1.5 : 1,
                        ),
                        borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 28, height: 28,
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primary : Colors.transparent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected ? AppColors.primary : AppColors.overlay15,
                                width: 1.5,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                letter,
                                style: AppTextStyles.inter(12, FontWeight.w600,
                                    color: isSelected ? Colors.white : AppColors.textMuted),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              q.options[i],
                              style: AppTextStyles.inter(13, isSelected ? FontWeight.w500 : FontWeight.w400,
                                  color: isSelected ? AppColors.textPrimary : AppColors.textSecondary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),
            LOButtonLime(
              label: 'Submit Answer',
              onTap: state.selectedAnswer != null ? notifier.submitAnswer : null,
              pulse: state.selectedAnswer != null,
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultsView extends ConsumerWidget {
  const _ResultsView({required this.state, required this.lessonId});
  final QuizState state;
  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final score = state.score;
    final total = state.quiz.questions.length;
    final pct = state.percentage;
    final passed = pct >= 70;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                color: passed ? AppColors.accentTint15 : AppColors.redTint12,
                shape: BoxShape.circle,
              ),
              child: Icon(
                passed ? Icons.emoji_events_rounded : Icons.refresh_rounded,
                color: passed ? AppColors.accent : AppColors.red,
                size: 40,
              ),
            ),
            const SizedBox(height: 20),
            Text(passed ? 'Quiz Passed! 🎉' : 'Keep Practicing', style: AppTextStyles.headlineMedium),
            const SizedBox(height: 8),
            Text(
              '$score out of $total correct · $pct%',
              style: AppTextStyles.inter(14, FontWeight.w400, color: AppColors.textMuted),
            ),
            const SizedBox(height: 32),
            LOButtonLime(label: 'Continue', onTap: () => context.pop()),
            const SizedBox(height: 12),
            LOButtonGhost(
              label: 'Retry Quiz',
              onTap: () => ref.read(quizNotifierProvider(lessonId).notifier).restart(),
            ),
          ],
        ),
      ),
    );
  }
}
