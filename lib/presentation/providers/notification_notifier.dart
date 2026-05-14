import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/course_providers.dart';
import '../../core/utils/result.dart';
import '../../domain/entities/app_notification.dart';

class NotificationNotifier extends AsyncNotifier<List<AppNotification>> {
  @override
  Future<List<AppNotification>> build() async {
    final result = await ref.read(getNotificationsUseCaseProvider)();
    return result.when(success: (d) => d, failure: (e) => throw Exception(e));
  }

  Future<void> markRead(String id) async {
    await ref.read(courseRepositoryProvider).markNotificationRead(id);
    state = state.whenData(
      (list) => list.map((n) => n.id == id ? n.copyWith(isRead: true) : n).toList(),
    );
  }

  Future<void> markAllRead() async {
    await ref.read(courseRepositoryProvider).markAllNotificationsRead();
    state = state.whenData(
      (list) => list.map((n) => n.copyWith(isRead: true)).toList(),
    );
  }

  int get unreadCount => state.valueOrNull?.where((n) => !n.isRead).length ?? 0;
}

final notificationNotifierProvider =
    AsyncNotifierProvider<NotificationNotifier, List<AppNotification>>(
        NotificationNotifier.new);
