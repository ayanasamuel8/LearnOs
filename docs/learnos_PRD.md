# LearnOS — Product Requirements Document

> Extracted from Claude Design project: LMS Mobile App Design  
> 14 screens · Dark-only UI · Flutter mobile app

---

## 1. App Identity

| Property | Value |
|----------|-------|
| App name | LearnOS |
| Platform | Flutter (iOS + Android) |
| Theme | Dark-only (always dark; no light mode) |
| Primary brand | Violet `#7C3AED` + Lime `#A3E635` |
| Font stack | Sora (headings) · Inter (body) · JetBrains Mono (numbers) |
| Nav pattern | Bottom nav (5 items) with ShellRoute |

---

## 2. Color Tokens

### Core Palette

| Token | Hex | Usage |
|-------|-----|-------|
| `canvas` | `#06030F` | Outermost page/body background |
| `surface` | `#0D0A1A` | Primary screen surface |
| `surfaceAlt` | `#0A0A14` | Alt surface (live session tiles) |
| `primary` | `#7C3AED` | Violet — active states, buttons, borders |
| `accent` | `#A3E635` | Lime — active nav, CTA buttons, progress fills |
| `primaryLight` | `#A78BFA` | Light violet — links, timestamps, badges |
| `primaryDeep` | `#4C1D95` | Deep purple — gradient stop |
| `primaryDark` | `#2D1B69` | Dark purple — gradient stop |
| `indigo` | `#4F46E5` | Indigo — avatar gradient stop |
| `textPrimary` | `#E2E8F0` | Primary text |
| `textSecondary` | `#94A3B8` | Secondary text |
| `textMuted` | `#64748B` | Muted text |
| `textDim` | `#475569` | Very muted / inactive |
| `textInactive` | `#3D3560` | Inactive nav, dim placeholders |
| `amber` | `#F59E0B` | Star ratings, quiz timer |
| `green` | `#10B981` | Success, positive growth, free badge |
| `red` | `#EF4444` | Error, end call, LIVE dot, sign out |
| `orange` | `#F97316` | Day streak fire |

### Surface Overlays (rgba white)

| Token | Value | Usage |
|-------|-------|-------|
| `cardBg` | `rgba(255,255,255,.04)` | Card / stat card background |
| `fieldBg` | `rgba(255,255,255,.05)` | Input field background |
| `iconBg` | `rgba(255,255,255,.06)` | Icon button background |
| `border` | `rgba(255,255,255,.07)` | Card borders, dividers |
| `trackBg` | `rgba(255,255,255,.08)` | Progress track, inactive tabs |
| `fieldBorder` | `rgba(255,255,255,.09)` | Input field border |
| `ringBg` | `rgba(255,255,255,.1)` | SVG ring track |
| `overlay12` | `rgba(255,255,255,.12)` | Cert card border, play button bg |
| `ghostBorder` | `rgba(255,255,255,.13)` | Ghost button border |
| `overlay15` | `rgba(255,255,255,.15)` | Course detail play button |

### Brand Overlays (rgba primary/accent)

| Token | Value | Usage |
|-------|-------|-------|
| `primaryTint8` | `rgba(124,58,237,.08)` | Unread notification row bg |
| `primaryTint10` | `rgba(124,58,237,.1)` | Currently-playing lesson row bg |
| `primaryTint12` | `rgba(124,58,237,.12)` | Notification icon bg |
| `primaryTint20` | `rgba(124,58,237,.2)` | BESTSELLER badge bg, stepper active |
| `primaryTint25` | `rgba(124,58,237,.25)` | Onboarding glow |
| `primaryTint30` | `rgba(124,58,237,.3)` | Bar chart inactive fill |
| `accentTint7` | `rgba(163,230,53,.07)` | Done lesson row bg |
| `accentTint10` | `rgba(163,230,53,.1)` | Profile header glow |
| `accentTint12` | `rgba(163,230,53,.12)` | QUIZ badge bg |
| `accentTint15` | `rgba(163,230,53,.15)` | Check icon bg, VERIFIED badge |
| `accentTint20` | `rgba(163,230,53,.2)` | Done lesson border |
| `accentTint30` | `rgba(163,230,53,.3)` | Pulse animation shadow |
| `greenTint12` | `rgba(16,185,129,.12)` | Calendar notif icon bg |
| `greenTint15` | `rgba(16,185,129,.15)` | FREE badge bg |
| `redTint12` | `rgba(239,68,68,.12)` | Quiz-due notif icon bg |
| `amberTint12` | `rgba(245,158,11,.12)` | Certificate-earned notif icon bg |
| `navBg` | `rgba(10,7,22,.97)` | Bottom nav background |

### Gradients

```
logoGradient:           linear-gradient(135deg, #7C3AED, #A3E635)
heroGradient:           linear-gradient(130deg, #2D1B69, #4C1D95)
onboardingBg:           linear-gradient(170deg, #0D0A1A 0%, #1E0A40 55%, #0D0A1A 100%)
onboardingCircle:       linear-gradient(135deg, #4C1D95, #7C3AED, #A3E635)
progressFill:           linear-gradient(90deg, #7C3AED, #A3E635)
courseDetailHero:       linear-gradient(135deg, #1E0A40, #4C1D95)
certCard:               linear-gradient(135deg, #1A1035, #2D1B69)
profileHeader:          linear-gradient(160deg, #1E0A40, #2D1B69)
avatarGradient:         linear-gradient(135deg, #7C3AED, #4F46E5)
videoControlsFade:      linear-gradient(transparent, rgba(0,0,0,.85))
```

---

## 3. Typography

### Font Families
- **Sora** (weights: 400, 600, 700, 800) — headings, brand, bold display, buttons
- **Inter** (weights: 400, 500, 600) — body, labels, captions, all UI strings
- **JetBrains Mono** (weights: 500, 600, 700) — numbers, stats, prices, timers

### Type Scale

| Role | Family | Size | Weight | Usage |
|------|--------|------|--------|-------|
| `displayLarge` | Sora | 30px / lh 1.15 | 800 | Onboarding hero heading |
| `displayMedium` | Sora | 26px | 700 | Sign In welcome |
| `headlineLarge` | Sora | 22px | 700 | Certificate name |
| `headlineMedium` | Sora | 20px | 700 | Screen titles, instructor greeting name |
| `headlineSmall` | Sora | 19px | 700 | LearnOS brand text |
| `titleLarge` | Sora | 18px | 700 | Quiz question, profile name, cert title |
| `titleMedium` | Sora | 16px | 700 | Hero card course name |
| `titleSmall` | Sora | 14px | 700 | Player chapter title, cert course |
| `labelLarge` | Sora | 14px | 600 | Section labels (`.sec-lbl`) |
| `labelMedium` | Sora | 13px | 600 | Instructor course title |
| `labelSmall` | Sora | 12px | 600 | Cert instructor signature |
| `bodyLarge` | Inter | 14px / lh 1.65 | 400 | Onboarding subtitle |
| `bodyMedium` | Inter | 13px | 400 | Fields, answers, search placeholder |
| `bodySmall` | Inter | 12px | 400 | Learn items, quiz answers, links |
| `captionLarge` | Inter | 11px | 400 | Muted text, notification body |
| `captionSmall` | Inter | 10px | 400 | Cert sub-labels |
| `numLarge` | JetBrains Mono | 22px | 700 | Course detail price, cert name font |
| `numMedium` | JetBrains Mono | 20px | 700 | Instructor stat numbers |
| `numSmall` | JetBrains Mono | 17px | 700 | Home stat cards, profile stats |
| `numTiny` | JetBrains Mono | 15px | 700 | Cert stat values |
| `numXs` | JetBrains Mono | 13px | 700 | Browse prices, course detail stats |
| `timer` | JetBrains Mono | 13px | 600 | Quiz timer, status bar time |

---

## 4. Spacing Tokens

| Token | Value | Usage |
|-------|-------|-------|
| `xs` | 4px | Dot gaps, tiny padding |
| `sm` | 8px | Chip gaps, icon gaps, dot indicators |
| `md` | 12px | Field gaps, card inner padding |
| `lg` | 14px | Standard padding (cards, buttons, stats) |
| `xl` | 16px | Standard field padding, screen content |
| `xxl` | 20px | Screen horizontal padding |
| `xxxl` | 24px | Section gaps |
| `section` | 18px | Between major home sections |
| `screen` | 20px | Side padding for screen content |

---

## 5. Border Radius Tokens

| Token | Value | Usage |
|-------|-------|-------|
| `xs` | 4px | Progress bars, chart bar tops |
| `sm` | 6px | Badges (BESTSELLER, FREE, QUIZ) |
| `md` | 8px | Cert logo, VERIFIED badge, profile settings rows |
| `field` | 12px | Input fields |
| `button` | 14px | Buttons (lime, violet, ghost), quiz answers, notif rows |
| `card` | 16px | Course cards, revenue chart |
| `chip` | 20px | Category/filter chips |
| `cert` | 20px | Certificate card |
| `hero` | 22px | Continue learning hero card |
| `phone` | 40px | Phone shell wrapper |
| `circle` | 50% | All avatars, dots, ring track, badges |

---

## 6. Screens

### Screen 1a — Onboarding
**Layout:** Full-screen, no status bar, no bottom nav, `flex column space-between`  
**Background:** `onboardingBg` gradient + purple radial glow overlay

**Components:**
- Skip link (top-right, `#475569`)
- Hero circle (200×200px, `onboardingCircle` gradient, glow shadow)
  - SVG laptop/book icon inside
- Headline: "Track Your Progress" (Sora 800 30px)
- Body: "Visual rings, streaks, and milestones keep you moving forward every day."
- Pagination dots: 3 dots (inactive 8×8, active 28×8 pill, violet)
- CTA: "Next →" (lime, full width, pulsing animation)
- Footer: "Already learning? Sign In" (violet link)

**Entry animation:** fadeUp staggered (fu1–fu4) on circle, heading, dots+CTA

---

### Screen 1b — Sign In
**Layout:** Full-screen, no status bar, no bottom nav  
**Background:** `#0D0A1A`, padding `52px 28px 36px`, gap `22px`

**Components:**
- LearnOS logo row: 38×38 icon (`logoGradient`, radius 11px) + "LearnOS" (Sora 700 19px)
- Heading: "Welcome back 👋" (Sora 700 26px)
- Subtitle: "Sign in to continue learning" (muted)
- Role toggle pill: Student | Instructor (active = violet bg, radius 11px inside 14px outer)
- Email field + Password field (with SVG prefix icons)
- "Forgot password?" (right-aligned, `#A78BFA`)
- "Sign In" CTA (lime, full width)
- "or" divider
- Social: Google | Apple (ghost buttons, 50/50 split, gap 10px)
- Footer: "No account? Sign Up" (`#A78BFA` link)

---

### Screen 1c — Home Dashboard
**Layout:** Status bar + scrollable content (604px) + bottom nav  
**Nav active:** Home

**Components:**
- Header row: greeting ("Good morning," + "Ayana 👋") | bell icon (violet dot) + avatar circle "A"
- Stats row (3 cards, gap 8px): "12 Courses" · "48h Learned" · "3 🏆 Certs"
- Continue Learning hero card (`heroGradient`, radius 22px, padding 20px):
  - "CONTINUE LEARNING" label (Inter 600 10px, letter-spacing 0.8px)
  - SVG progress ring (84×84, 7px stroke, 72% fill, animated `ringFill`)
  - "72%" text + "complete" sub
  - "Advanced Flutter Development" (Sora 700 16px)
  - "Chapter 5 of 9" · "~2h 30m left" (muted)
  - "Resume →" button (lime, radius 9px, padding 8×18)
- Categories: "Categories" label + "See all" + horizontal chips (Development active, Design, Business, Data)
- Featured section: "Featured" + "See all" + horizontal scroll of 155px-wide course cards
  - Card: 85px image area, title (Sora 600 11px), rating·duration, progress bar

**Data shown:**
- React Mastery — ⭐ 4.9 · 18h — 45% progress
- UI/UX Pro — ⭐ 4.7 · 24h — 0% progress

---

### Screen 1d — Browse / Discovery
**Layout:** Status bar + sticky search header + scrollable list + bottom nav  
**Nav active:** Browse

**Sticky header:**
- "Explore" title (Sora 700 20px)
- Search field (radius 14px, magnifier icon prefix)
- Filter chips: All (active), Development, Design, Business, Data
- Sort row: "1,240 courses found" | "Filter" link

**Course list (vertical scroll, gap 12px):**
Each row: 72×72 thumbnail (radius 10px), title (Sora 600 13px), ⭐·students·duration, price badge

| # | Course | Rating | Students | Duration | Price | Badge |
|---|--------|--------|----------|----------|-------|-------|
| 1 | Full-Stack Web Development | 4.9 | 4.2k | 42h | $49 | BESTSELLER |
| 2 | UX Design Fundamentals | 4.7 | 2.1k | 28h | Free | FREE |
| 3 | Data Science with Python | 4.8 | 3.4k | 36h | $79 | — |

---

### Screen 1e — Course Detail
**Layout:** Hero (210px, no status bar) + scrollable content + sticky bottom  
**No bottom nav**

**Hero:** `courseDetailHero` gradient, centered play button (60×60), back arrow (top-left, 36×36), share icon (top-right, 36×36)

**Content (padding 20px):**
- "Advanced Flutter Development" (Sora 700 20px)
- Instructor: 32×32 avatar "J" + "John Doe" + "⭐ 4.8 · 12.4k followers"
- Stats box (4 columns, 1px dividers): "2.4k students" · "24h duration" · "Adv level" · "EN language"
- Tab bar: Overview (active) · Curriculum · Instructor · Reviews
- "What you'll learn" (Sora 600 13px) with 3 check items (lime check circle, 16×16)

**Sticky bottom:**
- "$49" (JetBrains Mono 700 22px) / "~~$129~~" strikethrough
- "Enroll Now" (lime, pulsing, flex-1)

---

### Screen 1f — Course Player
**Layout:** Black status bar + video area (210px) + content (scrollable) + prev/next bar  
**No bottom nav**

**Video area (black bg):**
- Play/pause button (52×52, semi-transparent circle)
- Bottom controls gradient overlay: scrubber (3px, 35% filled, lime dot at 35%), rewind/pause/forward, "1.5×", grid icon

**Content area (#0D0A1A):**
- "Chapter 5: State Management" (Sora 700 14px)
- "Lesson 2 of 6 · 12:40" (muted)
- Tab bar: Lessons (active) · Notes · Q&A · Resources
- Lesson list (gap 2px):

| Lesson | Duration | State |
|--------|----------|-------|
| Intro to BLoC | 08:22 | Done |
| State Management Patterns | 12:40 | Playing |
| Cubit vs Bloc | 18:05 | Locked |
| Testing with BLoC | 22:10 | Locked |

**Bottom bar:** "← Previous" (ghost) · "Next →" (violet)

---

### Screen 1g — Quiz / Assessment
**Layout:** Status bar (amber timer right) + content  
**No bottom nav**

**Components:**
- Status bar right: timer "1:45" (JetBrains Mono 600 13px, `#F59E0B`)
- Progress: "Question 3 of 10" + QUIZ badge + progress bar (30%)
- Question (Sora 700 18px / lh 1.45): "What is the key difference between Stateful and Stateless widgets in Flutter?"
- Subtitle: "Select the best answer" (Inter 500 12px)
- 4 MCQ answers (A–D), B selected (violet border + gradient bg):
  - A: "Stateful widgets can have animations"
  - B: "Stateful widgets can rebuild when state changes" ← selected
  - C: "Stateless widgets use more memory"
  - D: "Stateful widgets are faster to render"
- "Submit Answer" (lime, full width, pulsing)

---

### Screen 1h — My Learning
**Layout:** Status bar + title + tab bar + scrollable list + bottom nav  
**Nav active:** Learning

**Components:**
- Title: "My Learning" (Sora 700 20px)
- Tab bar: In Progress (active) · Completed · Saved
- Course list (gap 14px), each row (padding 14px, gap 12px):
  - 64×64 thumbnail
  - Title (Sora 600 13px)
  - Chapter (muted)
  - Progress bar (gradient fill)
  - "72%" | "~2h left" row (JetBrains Mono + muted)

| Course | Chapter | Progress | Time Left |
|--------|---------|----------|-----------|
| Advanced Flutter Dev | Chapter 5 of 9 | 72% | ~2h left |
| React Mastery | Chapter 8 of 12 | 45% | ~5h left |
| UI/UX Fundamentals | Chapter 2 of 7 | 18% | ~8h left |

---

### Screen 1i — Certificate
**Layout:** Status bar + full-page scroll content  
**No bottom nav**

**Components:**
- Title: "Certificate" (Sora 700 18px)
- Certificate card (`certCard` gradient, radius 20px, padding 24px):
  - Logo row: 28×28 LearnOS icon + "LearnOS" | VERIFIED badge (lime star + "VERIFIED")
  - "CERTIFICATE OF COMPLETION" (Inter 500 10px, letter-spacing 0.5px, `rgba(255,255,255,.4)`)
  - Decorative circles (160×160 + 100×100, top-right, `rgba(255,255,255,.1)`)
  - "Ayana Johnson" (Sora 700 22px)
  - "has successfully completed" (Inter 400 11px)
  - "Advanced Flutter Development" (Sora 700 14px, `#A78BFA`)
  - Instructor: "John Doe" (signature underline, `rgba(255,255,255,.3)`)
  - Completed: "June 28, 2025"
- Stats row (3 cards, gap 8px): "24h Duration" · "94% Quiz Score" · "Adv Level"
- Action buttons: "↓ Download PDF" (lime, pulsing) · "Share" (ghost)

---

### Screen 1j — Instructor Dashboard
**Layout:** Status bar + scrollable content + instructor bottom nav  
**Nav active:** Dashboard

**Components:**
- Header: "Good morning," + "John 📊" (Sora 700 20px) + avatar
- 2×2 stat grid (gap 10px):

| Stat | Value | Trend |
|------|-------|-------|
| Total Students | 4.2k | ↑ 12% this month (green) |
| Revenue | $8.4k | ↑ 8% this month (green) |
| Avg Rating | 4.8 ⭐ | — |
| Courses Live | 6 | — |

- Revenue chart card (radius 16px): "Revenue" + Monthly/Weekly toggle + 7-bar chart (Jan–Jul)
  - Bars: Jan 40%, Feb 65%, Mar 45%, Apr 80%, May 55%, Jun 90%, Jul 75% (active, tooltip "$1.4k")
  - Inactive bars: `rgba(124,58,237,.3)` / Active bar: `#7C3AED`
- "My Courses" + "+ New" button
  - Advanced Flutter — 892 students · ⭐ 4.9 — $2.1k revenue
  - React Mastery — 1.2k students · ⭐ 4.8 — $3.8k revenue

---

### Screen 1k — Create Course
**Layout:** Status bar + header + stepper + scrollable content + bottom bar  
**No bottom nav**

**Components:**
- "Create Course" (Sora 700 20px)
- 4-step stepper (steps 1+2 active/violet, 3+4 gray):
  - 1: Details (violet) → 2: Curriculum (violet) → 3: Pricing (gray) → 4: Publish (gray)
- "Step 2: Build Curriculum" (Sora 600 14px)
- Section card (radius 14px):
  - "Section 1: Introduction" with collapse arrow
  - Lesson: "Welcome to the course" — 05:20
  - Lesson: "Setting up your env" — 12:10
  - Dashed "+ Add lesson" row
- Dashed "+ Add new section" row
- Bottom bar: "← Back" (ghost) | "Continue →" (lime, flex 2)

---

### Screen 1l — Live Session
**Layout:** Black status bar + 2×2 video grid + chat panel + controls bar  
**No bottom nav**

**Components:**
- Status bar: "LIVE" blinking red dot + "LIVE" text (`#EF4444`)
- 2×2 video grid (360×360px, gap 2px):
  - John (Host): "J" avatar, green "Host" badge bottom-left
  - Ayana (You): "A" avatar, violet 2px border (active speaker)
  - Maria: "M" avatar
  - +12 more: "+" circle
- Chat panel:
  - Header: "Live Chat" | "15 participants"
  - Messages: "Maria: Great explanation! 🙌" · "Kai: Can you repeat the BLoC part?"
  - Input: text field + violet 36px send button
- Controls (4): Mute · Video · Raise Hand · End (red `#EF4444` circle)

---

### Screen 1m — Notifications
**Layout:** Status bar + scrollable content + bottom nav  
**Nav active:** Notifs (badge "2")

**Components:**
- "Notifications" (Sora 700 20px) + "Mark all read" (`#A78BFA`)
- TODAY section:

| State | Title | Body | Time | Icon color |
|-------|-------|------|------|------------|
| UNREAD | New lesson available | Chapter 6 'Advanced State' is now live | 2 min ago | Lime |
| UNREAD | Quiz due in 24h | Complete 'Chapter 5 Quiz' before it expires | 1 hour ago | Red |
| READ | Certificate earned! 🎉 | You've completed 'React Mastery' | 3 hours ago | Amber |

- YESTERDAY section:

| State | Title | Body | Time | Icon color |
|-------|-------|------|------|------------|
| READ | Instructor replied | John Doe answered your Q&A question | Yesterday, 4:22 PM | Violet |
| READ | Live session starting soon | 'Advanced Flutter Q&A' starts in 30 min | Yesterday, 2:30 PM | Green |

---

### Screen 1n — Profile
**Layout:** Status bar + 160px gradient header + scrollable content + bottom nav  
**Nav active:** Profile

**Components:**
- Header (`profileHeader` gradient, 160px):
  - "Switch to Instructor" badge (top-right, glassmorphism)
  - 64×64 avatar "A" (3px `#0D0A1A` border)
  - "Ayana Johnson" (Sora 700 18px)
  - "Flutter developer & design enthusiast" (muted)
- Stats row (3 cards): "12 Courses" · "48h Learned" · "🔥 7 Day Streak" (orange)
- "Certificates (3)" + "View all":
  - Horizontal scroll of 3 mini cert cards (110×70px, radius 10px):
    - Flutter Dev (yellow gradient)
    - React Master (green gradient)
    - UI/UX Pro (red gradient)
- Settings list:
  - Account Settings (gray icon + chevron)
  - Notifications (gray icon + chevron)
  - Sign Out (red icon + red text `#EF4444` + red chevron)

---

## 7. Navigation Map

```
Bottom Nav (Student)
├── Home          → HomeScreen
├── Browse        → BrowseScreen
├── Learning      → MyLearningScreen
├── Notifs        → NotificationsScreen
└── Profile       → ProfileScreen

Bottom Nav (Instructor)
├── Dashboard     → InstructorDashboardScreen
├── Courses       → InstructorCoursesScreen (future)
├── [FAB +]       → CreateCourseScreen
├── Analytics     → AnalyticsScreen (future)
└── Profile       → ProfileScreen

Modal / Push Routes
├── Onboarding    → OnboardingScreen (first launch)
├── SignIn        → SignInScreen
├── CourseDetail  → CourseDetailScreen (from any course card)
├── LessonPlayer  → LessonPlayerScreen (from course detail/my learning)
├── Quiz          → QuizScreen (from lesson player / notification)
├── Certificate   → CertificateScreen (from my learning completed)
└── LiveSession   → LiveSessionScreen (from notification / instructor)
```

---

## 8. Mock Data

### Courses (5 courses)
```
1. Advanced Flutter Development
   - instructor: John Doe
   - rating: 4.8, students: 2400, duration: 24h, level: Advanced, language: EN
   - price: 49.0, originalPrice: 129.0
   - enrolled: true, progress: 0.72, currentChapter: 5, totalChapters: 9
   - badge: BESTSELLER

2. React Mastery
   - instructor: Sarah Chen
   - rating: 4.9, students: 4200, duration: 18h, level: Intermediate, language: EN
   - price: 49.0, originalPrice: 99.0
   - enrolled: true, progress: 0.45, currentChapter: 8, totalChapters: 12
   - badge: BESTSELLER

3. UI/UX Fundamentals
   - instructor: Mike Ross
   - rating: 4.7, students: 2100, duration: 28h, level: Beginner, language: EN
   - price: 0.0 (free), originalPrice: null
   - enrolled: true, progress: 0.18, currentChapter: 2, totalChapters: 7
   - badge: FREE

4. Full-Stack Web Development
   - instructor: Lisa Wang
   - rating: 4.9, students: 4200, duration: 42h, level: Intermediate, language: EN
   - price: 49.0, originalPrice: 129.0
   - enrolled: false, progress: 0.0
   - badge: BESTSELLER

5. Data Science with Python
   - instructor: Dr. Ahmed
   - rating: 4.8, students: 3400, duration: 36h, level: Intermediate, language: EN
   - price: 79.0, originalPrice: 149.0
   - enrolled: false, progress: 0.0
   - badge: null
```

### Lessons (for Advanced Flutter Development, Chapter 5)
```
1. Intro to BLoC          - 08:22 - done
2. State Management Patterns - 12:40 - playing (current)
3. Cubit vs Bloc          - 18:05 - locked
4. Testing with BLoC      - 22:10 - locked
```

### Quiz (5 questions for Course 1, Chapter 5)
```
Q1: What is the key difference between Stateful and Stateless widgets?
  A. Stateful widgets can have animations
  B. Stateful widgets can rebuild when state changes  ← correct
  C. Stateless widgets use more memory
  D. Stateful widgets are faster to render

Q2: Which method is called when setState() is invoked?
  A. initState()
  B. didUpdateWidget()
  C. build()  ← correct
  D. dispose()

[+ 3 more questions]
```

### Notifications (5 items)
```
1. UNREAD - New lesson available  - 2 min ago   - type: lesson
2. UNREAD - Quiz due in 24h       - 1 hour ago  - type: quiz
3. READ   - Certificate earned! 🎉 - 3 hours ago - type: certificate
4. READ   - Instructor replied    - Yesterday    - type: reply
5. READ   - Live session soon     - Yesterday    - type: live
```

### Certificates (3 earned)
```
1. Advanced Flutter Development - June 28, 2025 - 24h - 94% - Adv
2. React Mastery                - March 12, 2025 - 18h - 88% - Int
3. UI/UX Fundamentals           - January 5, 2025 - 28h - 91% - Beg
```

---

## 9. All UI States Per Screen

| Screen | States |
|--------|--------|
| Home | loaded (shown), loading (shimmer skeleton), empty (no courses) |
| Browse | loaded, loading, empty search results, error |
| Course Detail | loaded, loading skeleton, enrolled/not-enrolled (enroll CTA vs. continue) |
| Lesson Player | video loading, playing, paused, lesson done/playing/locked |
| Quiz | answering, selected (violet), submitted (correct/incorrect), results |
| My Learning | in-progress/completed/saved tabs, empty per tab, loading |
| Notifications | unread/read, empty, mark-all-read |
| Profile | student/instructor mode toggle |
| Certificate | loaded, share sheet open, download in-progress |
| Instructor Dashboard | loaded, chart monthly/weekly toggle |
| Create Course | stepper steps 1–4, section collapsed/expanded, add lesson dashed |
| Live Session | active speaker border, muted, chat message stream, end call |

---

## 10. Animation Specs

| Animation | Duration | Easing | Target |
|-----------|----------|--------|--------|
| `ringFill` | 1.5s, delay 0.2s | `Curves.fastOutSlowIn` | Home hero progress ring stroke |
| `fadeUp` stagger | 0.5s each, 0–0.3s delay | `Curves.ease` | Screen entry elements (4 groups) |
| `pulse` | 2s, infinite | default | Lime CTA buttons (Next, Enroll Now, Submit, Download PDF) |
| `blink` | 1.5s, infinite | default | LIVE red dot in Live Session |
| `shimmer` | (infinite, 0.5↔1.0 opacity) | ease | Loading skeleton placeholders |

---

## 11. Build Order

1. Splash (simple, gets app alive)
2. Onboarding + Sign In (entry flow, animations here)
3. Home Dashboard (most impressive, ring animation, hero card)
4. Course Detail (hero → sticky CTA pattern)
5. Lesson Player (video + lesson list)
6. Quiz / Assessment (timer, MCQ, submit flow)
7. My Learning (progress list + tabs)
8. Search / Browse (filter chips + course list)
9. Certificate (display + actions)
10. Instructor Dashboard (chart + stats grid)
11. Create Course (stepper)
12. Live Session (video grid + chat)
13. Notifications (grouped list)
14. Profile (header + settings)
