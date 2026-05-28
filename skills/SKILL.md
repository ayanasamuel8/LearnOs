# LearnOS — Implementation Skill

> Rules, patterns, and constraints for every file in this project.
> Read this before writing any screen or provider. No exceptions.

---

## 1. Folder Structure

```
lib/
├── main.dart                          # ProviderScope root, Hive init
├── app.dart                           # MaterialApp.router, theme wiring
├── core/
│   ├── theme/
│   │   ├── app_colors.dart            # Raw hex constants
│   │   ├── app_dimensions.dart        # Spacing + radius tokens
│   │   ├── app_text_styles.dart       # TextStyle definitions
│   │   ├── app_theme.dart             # ThemeData builder
│   │   └── learnos_colors.dart        # LearnOSColors ThemeExtension + context.lc.*
│   ├── router/
│   │   └── app_router.dart            # go_router with ShellRoute
│   ├── providers/
│   │   ├── theme_provider.dart        # StateProvider<ThemeMode>
│   │   ├── course_providers.dart      # Course-domain providers
│   │   ├── lesson_providers.dart      # Lesson-domain providers
│   │   ├── quiz_providers.dart        # Quiz-domain providers
│   │   ├── saved_providers.dart       # Saved courses providers
│   │   └── notification_providers.dart
│   └── utils/
│       └── result.dart                # Result<T> sealed class
├── data/
│   ├── mock/
│   │   ├── mock_courses.dart
│   │   ├── mock_lessons.dart
│   │   ├── mock_quizzes.dart
│   │   └── mock_notifications.dart
│   ├── datasources/
│   │   ├── course_remote_datasource.dart          # abstract
│   │   ├── course_remote_datasource_mock.dart     # Future.delayed impl
│   │   ├── course_local_datasource.dart           # abstract
│   │   └── course_local_datasource_hive.dart      # Hive impl
│   ├── models/
│   │   ├── course_model.dart
│   │   ├── lesson_model.dart
│   │   └── quiz_model.dart
│   └── repositories/
│       └── course_repository_impl.dart            # cache-first
├── domain/
│   ├── entities/
│   │   ├── course.dart
│   │   ├── lesson.dart
│   │   ├── quiz.dart
│   │   └── app_notification.dart
│   ├── repositories/
│   │   └── course_repository.dart                 # abstract interface
│   └── usecases/
│       ├── get_courses.dart
│       ├── get_course_by_id.dart
│       ├── get_lessons_by_course.dart
│       ├── get_quiz_by_lesson.dart
│       ├── get_enrolled_courses.dart
│       ├── toggle_enroll.dart
│       ├── update_progress.dart
│       └── get_notifications.dart
└── presentation/
    ├── providers/
    │   ├── course_list_notifier.dart
    │   ├── course_detail_notifier.dart
    │   ├── lesson_player_notifier.dart
    │   ├── quiz_notifier.dart
    │   ├── profile_notifier.dart
    │   └── search_notifier.dart
    └── screens/
        ├── splash/
        ├── onboarding/
        ├── sign_in/
        ├── home/
        ├── browse/
        ├── course_detail/
        ├── lesson_player/
        ├── quiz/
        ├── my_learning/
        ├── search/
        ├── notifications/
        ├── profile/
        ├── certificate/
        ├── instructor_dashboard/
        ├── create_course/
        └── live_session/
```

---

## 2. State Management — Riverpod Only

**No BLoC. No Cubit. No Provider. No raw setState except for local UI (scroll controllers, text fields, AnimationControllers).**

### Provider type decision tree:

| Situation | Provider type |
|-----------|---------------|
| Async data (loads from repo) | `AsyncNotifierProvider` |
| Sync mutable state (complex) | `NotifierProvider` |
| Simple toggle (theme, view mode) | `StateProvider` |
| One-shot read (detail by id) | `FutureProvider.family` |
| Parameterized (course by id, lesson by id) | `.family` modifier |

### Patterns:

```dart
// AsyncNotifierProvider
@riverpod
class CourseListNotifier extends _$CourseListNotifier {
  @override
  Future<List<Course>> build() async => ref.read(getCourseListUseCaseProvider)();
}

// NotifierProvider  
@riverpod
class QuizNotifier extends _$QuizNotifier {
  // ...
}

// StateProvider for toggles
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.dark);
final instructorModeProvider = StateProvider<bool>((ref) => false);

// FutureProvider.family for detail
final courseByIdProvider = FutureProvider.family<Course, String>(
  (ref, id) => ref.read(getCourseByIdUseCaseProvider)(id),
);
```

### In widgets:
```dart
// ALWAYS ref.watch() in build()
final courses = ref.watch(courseListNotifierProvider);

// ALWAYS ref.read() in callbacks
onPressed: () => ref.read(courseListNotifierProvider.notifier).refresh(),

// ALWAYS AsyncValue.when() for async state
courses.when(
  data: (list) => CourseListView(courses: list),
  loading: () => const CourseListSkeleton(),
  error: (e, _) => ErrorView(message: e.toString()),
);
```

---

## 3. Repository Pattern

### Domain layer (pure Dart — no Flutter imports):
```
domain/entities/Course         — immutable, Equatable
domain/repositories/CourseRepository — abstract, returns Future<Result<T>>
domain/usecases/GetCourses     — single call() method
```

### Data layer:
```
data/mock/mock_courses.dart    — raw List<Map<String,dynamic>> only
data/datasources/CourseRemoteDataSource     — abstract
data/datasources/CourseRemoteDataSourceMock — Future.delayed(600–1200ms)
data/datasources/CourseLocalDataSource      — abstract
data/datasources/CourseLocalDataSourceHive  — Hive boxes
data/models/CourseModel        — extends/implements Course, has fromJson/toJson/toEntity
data/repositories/CourseRepositoryImpl     — cache-first, write-through
```

### Cache-first flow:
```
1. Check Hive local cache
2. If hit → return immediately, then refresh in background
3. If miss → fetch from mock remote (Future.delayed), write to Hive, return
4. On mutation (enroll, progress) → write to Hive immediately + update mock
```

---

## 4. Theme System

### LearnOSColors ThemeExtension:

```dart
class LearnOSColors extends ThemeExtension<LearnOSColors> {
  final Color canvas;
  final Color surface;
  final Color primary;
  final Color accent;
  // ... all tokens from PRD
}
```

### Extension on BuildContext:
```dart
extension LearnOSColorsX on BuildContext {
  LearnOSColors get lc => Theme.of(this).extension<LearnOSColors>()!;
}
```

### Usage in widgets:
```dart
// CORRECT
Container(color: context.lc.surface)
Text('Hello', style: TextStyle(color: context.lc.textPrimary))

// WRONG — never do this
Container(color: const Color(0xFF0D0A1A))
Text('Hello', style: TextStyle(color: Colors.white))
```

### Always-dark: LearnOS is dark-only. ThemeMode is always dark. No light theme needed.

---

## 5. Navigation — go_router

```dart
final router = GoRouter(
  routes: [
    GoRoute(path: '/splash', builder: ...),
    GoRoute(path: '/onboarding', builder: ...),
    GoRoute(path: '/sign-in', builder: ...),
    ShellRoute(
      builder: (ctx, state, child) => AppScaffold(child: child),
      routes: [
        GoRoute(path: '/home', builder: ...),
        GoRoute(path: '/browse', builder: ...),
        GoRoute(path: '/my-learning', builder: ...),
        GoRoute(path: '/notifications', builder: ...),
        GoRoute(path: '/profile', builder: ...),
      ],
    ),
    GoRoute(path: '/course/:id', builder: ...),
    GoRoute(path: '/course/:id/player', builder: ...),
    GoRoute(path: '/course/:id/quiz', builder: ...),
    GoRoute(path: '/certificate/:id', builder: ...),
    GoRoute(path: '/instructor', builder: ...),
    GoRoute(path: '/create-course', builder: ...),
    GoRoute(path: '/live-session', builder: ...),
  ],
  redirect: (ctx, state) {
    // Send to /onboarding on first launch, /sign-in otherwise
  },
);
```

---

## 6. Widget Rules

### ConsumerWidget for all data screens:
```dart
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) { ... }
}
```

### ConsumerStatefulWidget only when local AnimationController needed:
```dart
class LessonPlayerScreen extends ConsumerStatefulWidget { ... }
class _LessonPlayerScreenState extends ConsumerState<LessonPlayerScreen>
    with SingleTickerProviderStateMixin { ... }
```

### Never `StatefulWidget` alone where data is involved.

---

## 7. Color Usage Rules

- **Zero hardcoded colors in widgets.** Always `context.lc.*` or `AppColors.*` constants.
- Exception: `Colors.transparent`, `Colors.black`, `Colors.white` in specific overlay contexts (video bg, shadow) are allowed only with comment.
- Progress fills always use `AppColors.progressFill` gradient.
- All text always uses theme color tokens.

---

## 8. Screen Build Checklist

Before marking any screen complete, verify:

- [ ] All data loaded via `ref.watch()` + `AsyncValue.when()`
- [ ] Loading state shows shimmer skeleton (not spinner alone)
- [ ] Error state shows ErrorView with retry button
- [ ] Empty state shows EmptyView with illustration text
- [ ] Zero hardcoded colors — every color from `context.lc.*`
- [ ] All fonts from `AppTextStyles.*`
- [ ] All spacing from `AppDimensions.*`
- [ ] Dark mode visually verified (it's always dark — just check contrast)
- [ ] All buttons are tappable and wire to a provider action
- [ ] Buttons that seem "UI-only" in design have real functionality implemented

---

## 9. Buttons Without Design Functionality — Implement As:

| Button | Functionality |
|--------|---------------|
| "Resume →" on hero | navigate to `/course/:id/player` |
| "See all" (Categories) | navigate to `/browse` with filter |
| "Enroll Now" | `toggleEnroll(courseId)` via notifier |
| "Submit Answer" | `submitAnswer(answerId)` → show result → auto-advance |
| "Download PDF" | show snackbar "Certificate downloaded" (mock) |
| "Share" | show share sheet (mock snackbar) |
| "← Back / Next →" (player) | navigate prev/next lesson |
| "Mark all read" | `markAllRead()` on notification notifier |
| "Switch to Instructor" | toggle `instructorModeProvider` → push `/instructor` |
| "+ New" (instructor) | navigate to `/create-course` |
| "← Back / Continue →" (create) | stepper prev/next step |
| Mute/Video/Raise Hand (live) | toggle local state (bool) |
| End (live) | pop to previous route |
| Send (chat) | add message to local chat list |

---

## 10. Mock Latency

All mock remote datasource calls use:
```dart
await Future.delayed(Duration(milliseconds: 600 + Random().nextInt(600)));
```

This simulates real network latency (600–1200ms) and ensures loading states are visible.

---

## 11. DI — Provider Definitions

```
core/providers/course_providers.dart    → courseRepositoryProvider, getCourseListUseCaseProvider, ...
core/providers/lesson_providers.dart    → lessonRepositoryProvider (reuses same repo for now)
core/providers/quiz_providers.dart      → quizRepositoryProvider
core/providers/notification_providers.dart
presentation/providers/               → notifiers (consume use cases from core/providers/)
```

**One provider file per feature domain. No god-provider files.**

---

## 12. Commit Message Format

```
type: short description (imperative, lowercase, no period)

Types: feat, fix, refactor, style, docs, chore, test
Max 72 chars in subject line.
No "Co-authored-by" lines.
```
