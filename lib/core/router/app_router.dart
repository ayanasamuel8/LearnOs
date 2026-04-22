import 'package:go_router/go_router.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/sign_in/sign_in_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/browse/browse_screen.dart';
import '../../presentation/screens/my_learning/my_learning_screen.dart';
import '../../presentation/screens/notifications/notifications_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/course_detail/course_detail_screen.dart';
import '../../presentation/screens/lesson_player/lesson_player_screen.dart';
import '../../presentation/screens/quiz/quiz_screen.dart';
import '../../presentation/screens/certificate/certificate_screen.dart';
import '../../presentation/screens/instructor_dashboard/instructor_dashboard_screen.dart';
import '../../presentation/screens/create_course/create_course_screen.dart';
import '../../presentation/screens/live_session/live_session_screen.dart';
import '../../presentation/widgets/app_scaffold.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (_, __) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (_, __) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/sign-in',
      builder: (_, __) => const SignInScreen(),
    ),
    ShellRoute(
      builder: (ctx, state, child) => AppScaffold(child: child),
      routes: [
        GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
        GoRoute(path: '/browse', builder: (_, __) => const BrowseScreen()),
        GoRoute(path: '/my-learning', builder: (_, __) => const MyLearningScreen()),
        GoRoute(path: '/notifications', builder: (_, __) => const NotificationsScreen()),
        GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
      ],
    ),
    GoRoute(
      path: '/course/:id',
      builder: (_, state) => CourseDetailScreen(courseId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/course/:id/player',
      builder: (_, state) => LessonPlayerScreen(courseId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/course/:id/quiz/:lessonId',
      builder: (_, state) => QuizScreen(
        courseId: state.pathParameters['id']!,
        lessonId: state.pathParameters['lessonId']!,
      ),
    ),
    GoRoute(
      path: '/certificate/:id',
      builder: (_, state) => CertificateScreen(certificateId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/instructor',
      builder: (_, __) => const InstructorDashboardScreen(),
    ),
    GoRoute(
      path: '/create-course',
      builder: (_, __) => const CreateCourseScreen(),
    ),
    GoRoute(
      path: '/live-session',
      builder: (_, __) => const LiveSessionScreen(),
    ),
  ],
);
