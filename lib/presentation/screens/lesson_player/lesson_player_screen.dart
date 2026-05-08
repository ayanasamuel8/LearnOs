import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../domain/entities/lesson.dart';
import '../../providers/lesson_player_notifier.dart';
import '../../widgets/lo_buttons.dart';
import '../../widgets/lo_shimmer.dart';

class LessonPlayerScreen extends ConsumerWidget {
  const LessonPlayerScreen({super.key, required this.courseId});
  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerAsync = ref.watch(lessonPlayerNotifierProvider(courseId));

    return Scaffold(
      backgroundColor: Colors.black,
      body: playerAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        error: (e, _) => LOErrorView(message: e.toString(), onRetry: () => ref.invalidate(lessonPlayerNotifierProvider(courseId))),
        data: (state) => _PlayerView(state: state, courseId: courseId),
      ),
    );
  }
}

class _PlayerView extends ConsumerStatefulWidget {
  const _PlayerView({required this.state, required this.courseId});
  final LessonPlayerState state;
  final String courseId;

  @override
  ConsumerState<_PlayerView> createState() => _PlayerViewState();
}

class _PlayerViewState extends ConsumerState<_PlayerView> {
  int _tab = 0;
  static const _tabs = ['Lessons', 'Notes', 'Q&A', 'Resources'];

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final notifier = ref.read(lessonPlayerNotifierProvider(widget.courseId).notifier);

    return Column(
      children: [
        // Video area
        SizedBox(
          height: AppDimensions.videoHeight + MediaQuery.of(context).padding.top,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Container(color: Colors.black),
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(gradient: AppColors.videoControlsFade),
                ),
              ),
              Positioned.fill(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: MediaQuery.of(context).padding.top),
                    GestureDetector(
                      onTap: notifier.togglePlay,
                      child: Container(
                        width: AppDimensions.playButtonMd,
                        height: AppDimensions.playButtonMd,
                        decoration: BoxDecoration(
                          color: AppColors.overlay12,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.overlay15, width: 1.5),
                        ),
                        child: Icon(
                          s.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Controls
              Positioned(
                bottom: 0, left: 0, right: 0,
                child: Column(
                  children: [
                    // Scrubber
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 3,
                          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5),
                          activeTrackColor: AppColors.accent,
                          inactiveTrackColor: AppColors.overlay15,
                          thumbColor: AppColors.accent,
                          overlayShape: SliderComponentShape.noOverlay,
                        ),
                        child: Slider(
                          value: s.progress,
                          onChanged: (v) => notifier.seek(v),
                        ),
                      ),
                    ),
                    // Controls row
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: notifier.previousLesson,
                            child: const Icon(Icons.replay_10_rounded, color: Colors.white, size: 24),
                          ),
                          const SizedBox(width: 14),
                          GestureDetector(
                            onTap: notifier.togglePlay,
                            child: Icon(
                              s.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 14),
                          GestureDetector(
                            onTap: notifier.nextLesson,
                            child: const Icon(Icons.forward_10_rounded, color: Colors.white, size: 24),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: notifier.cycleSpeed,
                            child: Text('${s.speed}×', style: AppTextStyles.speedLabel.copyWith(color: Colors.white)),
                          ),
                          const SizedBox(width: 14),
                          const Icon(Icons.grid_view_rounded, color: Colors.white, size: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Back button
              Positioned(
                top: MediaQuery.of(context).padding.top + 8, left: 12,
                child: GestureDetector(
                  onTap: () => context.pop(),
                  child: Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      color: Colors.black.withAlpha(102),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Content
        Expanded(
          child: Container(
            color: AppColors.surface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.currentLesson?.title ?? 'Loading...',
                        style: AppTextStyles.titleSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Lesson ${(s.currentIndex + 1)} of ${s.lessons.length} · ${s.currentLesson?.durationLabel ?? ''}',
                        style: AppTextStyles.muted,
                      ),
                    ],
                  ),
                ),
                // Tab bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
                  child: Row(
                    children: List.generate(_tabs.length, (i) {
                      final isActive = i == _tab;
                      return GestureDetector(
                        onTap: () => setState(() => _tab = i),
                        child: Container(
                          padding: const EdgeInsets.only(bottom: 10, right: 20),
                          decoration: BoxDecoration(
                            border: Border(bottom: BorderSide(
                              color: isActive ? AppColors.primary : Colors.transparent,
                              width: 2,
                            )),
                          ),
                          child: Text(
                            _tabs[i],
                            style: AppTextStyles.tabLabel.copyWith(
                              color: isActive ? AppColors.primary : AppColors.textInactive,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                // Lesson list
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
                    itemCount: s.lessons.length,
                    itemBuilder: (_, i) => _LessonRow(
                      lesson: s.lessons[i],
                      isCurrentIndex: i == s.currentIndex,
                      onTap: () => ref
                          .read(lessonPlayerNotifierProvider(widget.courseId).notifier)
                          .selectLesson(i),
                    ),
                  ),
                ),
                // Prev / Next
                Container(
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: AppColors.border)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: LOButtonGhost(
                          label: '← Previous',
                          onTap: s.currentIndex > 0 ? notifier.previousLesson : null,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: LOButtonViolet(
                          label: 'Next →',
                          onTap: s.currentIndex < s.lessons.length - 1 ? notifier.nextLesson : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LessonRow extends StatelessWidget {
  const _LessonRow({required this.lesson, required this.isCurrentIndex, required this.onTap});
  final Lesson lesson;
  final bool isCurrentIndex;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDone = lesson.state == LessonState.done;
    final isPlaying = lesson.state == LessonState.playing || isCurrentIndex;
    final isLocked = lesson.state == LessonState.locked && !isCurrentIndex;

    Color bg = Colors.transparent;
    Color border = Colors.transparent;
    Color iconBg = AppColors.cardBg;
    Color iconColor = AppColors.textMuted;
    IconData icon = Icons.play_arrow_rounded;
    String stateLabel = lesson.durationLabel;

    if (isDone) {
      bg = AppColors.accentTint7;
      border = AppColors.accentTint20;
      iconBg = AppColors.accent;
      iconColor = AppColors.canvas;
      icon = Icons.check_rounded;
      stateLabel = '${lesson.durationLabel} · Done';
    } else if (isPlaying) {
      bg = AppColors.primaryTint10;
      border = AppColors.primaryTint20;
      iconBg = AppColors.primary;
      iconColor = Colors.white;
      icon = Icons.play_arrow_rounded;
      stateLabel = '${lesson.durationLabel} · Playing';
    } else if (isLocked) {
      iconBg = AppColors.trackBg;
      iconColor = AppColors.textMuted;
      icon = Icons.lock_outline_rounded;
      stateLabel = '${lesson.durationLabel} · Locked';
    }

    return GestureDetector(
      onTap: isLocked ? null : onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bg,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Container(
              width: 28, height: 28,
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, color: iconColor, size: 14),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: AppTextStyles.inter(11, FontWeight.w500,
                        color: isLocked ? AppColors.textMuted : AppColors.textPrimary),
                  ),
                  Text(stateLabel, style: AppTextStyles.muted.copyWith(fontSize: 10)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
