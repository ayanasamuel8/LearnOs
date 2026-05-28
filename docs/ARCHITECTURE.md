# LearnOS — Architecture

## Layers

```
Presentation  ←  domain/usecases  ←  data/repositories  ←  data/datasources
```

Every layer only knows the layer to its right — the domain is pure Dart with no Flutter or package imports.

## Domain

### Entities

Pure Dart classes extending `Equatable`. No serialization, no framework code.

```dart
class Course extends Equatable {
  final String id, title, instructor, category;
  final double progress;
  final bool enrolled;
  // ...
}
```

### Repositories (abstract)

Define contracts only. The data layer provides the implementation.

```dart
abstract interface class CourseRepository {
  Future<Result<List<Course>>> getCourses();
  Future<Result<Course>> getCourseById(String id);
  // ...
}
```

### Use Cases

Each use case wraps a single repository method with a `call()`.

```dart
class GetCourses {
  const GetCourses(this._repo);
  final CourseRepository _repo;
  Future<Result<List<Course>>> call() => _repo.getCourses();
}
```

## Data

### Result<T>

Sealed class returned by all repository methods.

```dart
sealed class Result<T> {}
final class Success<T> extends Result<T> { final T data; }
final class Failure<T> extends Result<T> { final String error; }
```

### Repository pattern

Cache-first: check Hive → return + background refresh if hit; fetch remote + cache if miss.

```
getCourses()
  ├── localDatasource.getCourses() → hit?
  │     ├── yes → return cached, _refreshInBackground()
  │     └── no  → remoteDatasource.getCourses() → cache → return
  └── error handling at each step
```

### Mock datasource

Simulates realistic latency:

```dart
await Future.delayed(Duration(milliseconds: 600 + _rng.nextInt(600)));
```

## Presentation

### Riverpod providers

| Need | Provider type |
|---|---|
| Async data from repository | `AsyncNotifierProvider` |
| Sync mutable state | `NotifierProvider` |
| Simple flag/toggle | `StateProvider` |
| Parameterized async | `AsyncNotifierProvider.family` |

Example — course list:

```dart
class CourseListNotifier extends AsyncNotifier<List<Course>> {
  @override
  Future<List<Course>> build() async {
    final result = await ref.read(getCourseListUseCaseProvider)();
    return result.dataOrThrow;
  }
}
```

### GoRouter structure

```
/splash
/onboarding
/sign-in
ShellRoute (AppScaffold with bottom nav)
  /home
  /browse
  /my-learning
  /notifications
  /profile
/course/:id
/course/:id/player
/course/:id/quiz/:lessonId
/certificate/:id
/instructor
/create-course
/live-session
```

## Design System

### Color tokens (`AppColors`)

- `canvas` `#06030F` — deepest background
- `surface` `#0D0A1A` — screen backgrounds
- `primary` `#7C3AED` — violet brand
- `accent` `#A3E635` — lime CTA
- `textPrimary` `#E2E8F0`, `textMuted` `#64748B`
- All overlays expressed as alpha composites (`primaryTint8`, `accentTint15`, etc.)

### Typography

| Role | Font | Weight | Size |
|---|---|---|---|
| Display | Sora | 800 | 30px |
| Headline | Sora | 700 | 20px |
| Body | Inter | 400 | 13px |
| Numbers | JetBrains Mono | 700 | varies |
| Nav labels | Inter | 500 | 9px |

### ThemeExtension

`LearnOSColors` extends `ThemeExtension<LearnOSColors>` and is registered in `AppTheme.dark`. Accessed via the `context.lc` BuildContext extension — zero hardcoded colors in widgets.
