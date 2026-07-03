<div align="center">

# LearnOS

A full-featured mobile LMS built with Flutter — video lessons, interactive quizzes, progress tracking, certificates, and a complete instructor dashboard. Always dark. Pixel-precise design system.

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Riverpod](https://img.shields.io/badge/State-Riverpod-7C3AED)](https://riverpod.dev)
[![License](https://img.shields.io/badge/License-MIT-A3E635)](LICENSE)

</div>

---

## Screenshots

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/slider-1.png" width="200"/><br/><sub>Onboarding</sub></td>
    <td align="center"><img src="docs/screenshots/login.png" width="200"/><br/><sub>Sign In</sub></td>
    <td align="center"><img src="docs/screenshots/home-student.png" width="200"/><br/><sub>Home Dashboard</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/search-student.png" width="200"/><br/><sub>Browse & Explore</sub></td>
    <td align="center"><img src="docs/screenshots/learning-student.png" width="200"/><br/><sub>My Learning</sub></td>
    <td align="center"><img src="docs/screenshots/notification-student.png" width="200"/><br/><sub>Notifications</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/profile.png" width="200"/><br/><sub>Profile</sub></td>
    <td align="center"><img src="docs/screenshots/home-instructor.png" width="200"/><br/><sub>Instructor Dashboard</sub></td>
    <td align="center"><img src="docs/screenshots/create-course-1.png" width="200"/><br/><sub>Create Course</sub></td>
  </tr>
</table>

---

## Screens

| Screen | Description |
|---|---|
| Onboarding | 3-page feature walkthrough with animated gradient circle |
| Sign In | Student / Instructor role toggle, social sign-in |
| Home | Progress ring (CustomPainter), continue learning hero, featured courses |
| Browse | Real-time search, category filter chips, badge rows |
| Course Detail | Hero gradient, 4-tab layout, enroll action |
| Lesson Player | Video controls, scrubber, speed cycle, lesson list |
| Quiz | MCQ with animated selection, countdown timer, auto-advance, results |
| My Learning | Tabbed: In Progress · Completed · Saved |
| Notifications | Grouped by TODAY/YESTERDAY/EARLIER, unread indicator, mark read |
| Profile | Stats, certificate mini-cards, switch to Instructor |
| Certificate | Full cert card, VERIFIED badge, download & share |
| Instructor Dashboard | 2×2 stats grid, revenue bar chart, course list |
| Create Course | 4-step stepper: Details → Content → Pricing → Review |
| Live Session | 2×2 video grid, real-time chat panel, blinking LIVE indicator |

## Stack

| Layer | Technology |
|---|---|
| Framework | Flutter 3.x + Dart 3.x |
| State | Riverpod — `AsyncNotifierProvider`, `NotifierProvider`, `StateProvider`, `.family` |
| Navigation | GoRouter — `ShellRoute` for bottom nav, push routes for detail screens |
| Local cache | Hive Flutter — write-through, cache-first repository pattern |
| Fonts | Google Fonts — Sora (headings), Inter (body), JetBrains Mono (numbers) |
| Animation | flutter_animate — screen entry, pulse CTA, animated bar chart |
| Architecture | Clean Architecture — domain / data / presentation with `Result<T>` sealed class |

## Project Structure

```
lib/
├── core/
│   ├── providers/        # Riverpod providers for datasources, repositories, use cases
│   ├── router/           # GoRouter (ShellRoute + push routes)
│   ├── theme/            # AppColors, AppDimensions, AppTextStyles, LearnOSColors ThemeExtension
│   └── utils/            # Result<T> sealed class with when() extension
├── data/
│   ├── datasources/      # Remote mock (latency-simulated) + Hive local cache
│   ├── mock/             # Seed data — 5 courses, lessons, quizzes, notifications, certs
│   ├── models/           # fromJson/toJson models
│   └── repositories/     # Cache-first: Hive hit → return + background refresh; miss → fetch + cache
├── domain/
│   ├── entities/         # Pure Dart entities (Equatable) — no Flutter imports
│   ├── repositories/     # Abstract interfaces
│   └── usecases/         # Single call() use cases
└── presentation/
    ├── providers/         # Screen-level Riverpod notifiers
    ├── screens/           # 14 screens across student + instructor flows
    └── widgets/           # LOButton*, LOThumbnail, LOBadge, LOAvatar, LOProgressBar, LOShimmer
```

## Getting Started

```bash
flutter pub get
flutter run
```

Requires Flutter 3.19+ and Dart 3.3+.

## Architecture

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the data flow, provider hierarchy, and design token system.

## License

MIT © 2026 Ayana Samuel
