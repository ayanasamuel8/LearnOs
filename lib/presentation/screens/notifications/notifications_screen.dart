import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/learnos_colors.dart';
import '../../../domain/entities/app_notification.dart';
import '../../providers/notification_notifier.dart';
import '../../widgets/lo_shimmer.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifAsync = ref.watch(notificationNotifierProvider);

    return Scaffold(
      backgroundColor: context.lc.surface,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Notifications', style: AppTextStyles.headlineMedium),
                  GestureDetector(
                    onTap: () => ref.read(notificationNotifierProvider.notifier).markAllRead(),
                    child: Text('Mark all read', style: AppTextStyles.link),
                  ),
                ],
              ),
            ),
            Expanded(
              child: notifAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.all(AppDimensions.screen),
                  child: LOCourseListSkeleton(),
                ),
                error: (e, _) => LOErrorView(
                  message: e.toString(),
                  onRetry: () => ref.invalidate(notificationNotifierProvider),
                ),
                data: (notifs) {
                  if (notifs.isEmpty) {
                    return const LOEmptyView(
                      message: 'All caught up! No notifications.',
                      icon: Icons.notifications_off_outlined,
                    );
                  }

                  final now = DateTime.now();
                  final today = notifs.where((n) => _isToday(n.timestamp, now)).toList();
                  final yesterday = notifs.where((n) => _isYesterday(n.timestamp, now)).toList();
                  final older = notifs.where((n) => !_isToday(n.timestamp, now) && !_isYesterday(n.timestamp, now)).toList();

                  return ListView(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    children: [
                      if (today.isNotEmpty) ...[
                        _SectionHeader(label: 'TODAY'),
                        const SizedBox(height: 10),
                        ...today.map((n) => _NotifRow(notif: n)),
                        const SizedBox(height: 18),
                      ],
                      if (yesterday.isNotEmpty) ...[
                        _SectionHeader(label: 'YESTERDAY'),
                        const SizedBox(height: 10),
                        ...yesterday.map((n) => _NotifRow(notif: n)),
                        const SizedBox(height: 16),
                      ],
                      if (older.isNotEmpty) ...[
                        _SectionHeader(label: 'EARLIER'),
                        const SizedBox(height: 10),
                        ...older.map((n) => _NotifRow(notif: n)),
                      ],
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _isToday(DateTime t, DateTime now) =>
      t.year == now.year && t.month == now.month && t.day == now.day;

  bool _isYesterday(DateTime t, DateTime now) {
    final yesterday = now.subtract(const Duration(days: 1));
    return t.year == yesterday.year && t.month == yesterday.month && t.day == yesterday.day;
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(label, style: AppTextStyles.notifSection.copyWith(color: AppColors.textMuted));
  }
}

class _NotifRow extends ConsumerWidget {
  const _NotifRow({required this.notif});
  final AppNotification notif;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        if (!notif.isRead) {
          ref.read(notificationNotifierProvider.notifier).markRead(notif.id);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: notif.isRead ? Colors.transparent : AppColors.primaryTint8,
          border: notif.isRead
              ? null
              : const Border(left: BorderSide(color: AppColors.primary, width: 3)),
          borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: _iconBg(notif.type),
                shape: BoxShape.circle,
              ),
              child: Icon(_icon(notif.type), color: _iconColor(notif.type), size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(notif.title, style: AppTextStyles.notifTitle),
                  const SizedBox(height: 2),
                  Text(notif.body, style: AppTextStyles.notifBody, maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text(
                    _formatTime(notif.timestamp),
                    style: notif.isRead ? AppTextStyles.notifTime : AppTextStyles.notifTimeUnread,
                  ),
                ],
              ),
            ),
            if (!notif.isRead) ...[
              const SizedBox(width: 8),
              Container(
                width: 8, height: 8,
                margin: const EdgeInsets.only(top: 4),
                decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _iconBg(NotificationType type) => switch (type) {
        NotificationType.lesson => AppColors.accentTint12,
        NotificationType.quiz => AppColors.redTint12,
        NotificationType.certificate => AppColors.amberTint12,
        NotificationType.reply => AppColors.primaryTint12,
        NotificationType.live => AppColors.greenTint12,
      };

  Color _iconColor(NotificationType type) => switch (type) {
        NotificationType.lesson => AppColors.accent,
        NotificationType.quiz => AppColors.red,
        NotificationType.certificate => AppColors.amber,
        NotificationType.reply => AppColors.primary,
        NotificationType.live => AppColors.green,
      };

  IconData _icon(NotificationType type) => switch (type) {
        NotificationType.lesson => Icons.play_circle_outline_rounded,
        NotificationType.quiz => Icons.quiz_outlined,
        NotificationType.certificate => Icons.workspace_premium_outlined,
        NotificationType.reply => Icons.reply_outlined,
        NotificationType.live => Icons.live_tv_outlined,
      };

  String _formatTime(DateTime t) {
    final now = DateTime.now();
    final diff = now.difference(t);
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hour${diff.inHours == 1 ? '' : 's'} ago';
    return DateFormat('MMM d, h:mm a').format(t);
  }
}
