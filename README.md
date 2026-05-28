# LearnOS

A full-featured mobile LMS built with Flutter — video lessons, interactive quizzes, progress tracking, certificates, and an instructor dashboard. Always dark. Pixel-precise design system.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)
![Riverpod](https://img.shields.io/badge/State-Riverpod-7C3AED)
![License](https://img.shields.io/badge/License-MIT-A3E635)

---

## Screens

| Screen | Description |
|---|---|
| Splash | Animated logo entry |
| Onboarding | 3-page feature walkthrough |
| Sign In | Student / Instructor role toggle |
| Home | Progress ring, continue learning, featured courses |
| Browse | Search + filter + sort across all courses |
| Course Detail | Hero, tabs (Overview · Curriculum · Instructor · Reviews), enroll |
| Lesson Player | Video controls, lesson list, speed cycling, prev/next |
| Quiz | MCQ, auto-advance, timer countdown, results |
| My Learning | Tabbed (In Progress · Completed · Saved) |
| Notifications | Grouped by time, unread indicator, mark read |
| Profile | Stats, certificate mini-cards, settings |
| Certificate | Full cert card, download/share |
| Instructor Dashboard | Stats grid, revenue bar chart, course list |
| Create Course | 4-step stepper (Details → Content → Pricing → Review) |
| Live Session | 2×2 video grid, real-time chat, controls bar |

## Stack

- **Flutter** 3.x + **Dart** 3.x
- **Riverpod** — AsyncNotifierProvider, NotifierProvider, StateProvider, .family
- **GoRouter** — ShellRoute for bottom nav, push routes for detail screens
- **Hive Flutter** — local cache, write-through pattern
- **Google Fonts** — Sora (headings), Inter (body), JetBrains Mono (numbers)
- **flutter_animate** — screen entry animations, pulse effects
- **Clean Architecture** — domain/data/presentation layers with Result<T> sealed class

## Project Structure

```
lib/
├── core/
│   ├── providers/        # Riverpod providers for datasources, repositories, use cases
│   ├── router/           # GoRouter config (ShellRoute + push routes)
│   ├── theme/            # AppColors, AppDimensions, AppTextStyles, LearnOSColors
│   └── utils/            # Result<T> sealed class
├── data/
│   ├── datasources/      # Remote mock + Hive local datasources
│   ├── mock/             # Seed data (5 courses, lessons, quizzes, notifications, certs)
│   ├── models/           # fromJson/toJson models
│   └── repositories/     # Cache-first implementations
├── domain/
│   ├── entities/         # Pure Dart entities (Equatable)
│   ├── repositories/     # Abstract interfaces
│   └── usecases/         # Single-method use cases
└── presentation/
    ├── providers/         # Screen-level Riverpod notifiers
    ├── screens/           # 15 screens
    └── widgets/           # Shared widgets (LOButton*, LOThumbnail, LOBadge, etc.)
```

## Getting Started

```bash
flutter pub get
flutter run
```

Requires Flutter 3.19+ and Dart 3.3+.

## Architecture

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for a deep-dive into the data flow, provider hierarchy, and design token system.

## License

MIT © 2026 Ayana Samuel
