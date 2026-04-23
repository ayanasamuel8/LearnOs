import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/learnos_colors.dart';
import '../../presentation/providers/notification_notifier.dart';

class AppScaffold extends ConsumerWidget {
  const AppScaffold({super.key, required this.child});
  final Widget child;

  static const _tabs = [
    _NavTab(icon: Icons.home_outlined, activeIcon: Icons.home_rounded, label: 'Home', path: '/home'),
    _NavTab(icon: Icons.search_outlined, activeIcon: Icons.search_rounded, label: 'Browse', path: '/browse'),
    _NavTab(icon: Icons.play_circle_outline, activeIcon: Icons.play_circle_rounded, label: 'Learning', path: '/my-learning'),
    _NavTab(icon: Icons.notifications_outlined, activeIcon: Icons.notifications_rounded, label: 'Notifs', path: '/notifications'),
    _NavTab(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, label: 'Profile', path: '/profile'),
  ];

  int _selectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    return switch (location) {
      '/home' => 0,
      '/browse' => 1,
      '/my-learning' => 2,
      '/notifications' => 3,
      '/profile' => 4,
      _ => 0,
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = _selectedIndex(context);
    final unread = ref.watch(
      notificationNotifierProvider.select((s) => s.valueOrNull?.where((n) => !n.isRead).length ?? 0),
    );

    return Scaffold(
      backgroundColor: context.lc.surface,
      body: child,
      bottomNavigationBar: Container(
        height: 72,
        decoration: BoxDecoration(
          color: AppColors.navBg,
          border: const Border(top: BorderSide(color: AppColors.border)),
        ),
        child: Row(
          children: List.generate(_tabs.length, (i) {
            final tab = _tabs[i];
            final isActive = i == selected;
            return Expanded(
              child: GestureDetector(
                onTap: () => context.go(tab.path),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    if (isActive)
                      Container(
                        width: 18,
                        height: 2,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(1),
                        ),
                      )
                    else
                      const SizedBox(height: 2),
                    const SizedBox(height: 8),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(
                          isActive ? tab.activeIcon : tab.icon,
                          color: isActive ? AppColors.accent : AppColors.textInactive,
                          size: 22,
                        ),
                        if (tab.path == '/notifications' && unread > 0)
                          Positioned(
                            top: -4,
                            right: -6,
                            child: Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.canvas, width: 2),
                              ),
                              child: Center(
                                child: Text(
                                  '$unread',
                                  style: AppTextStyles.notifBadge.copyWith(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tab.label,
                      style: AppTextStyles.navLabel.copyWith(
                        color: isActive ? AppColors.accent : AppColors.textInactive,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavTab {
  const _NavTab({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.path,
  });
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String path;
}
