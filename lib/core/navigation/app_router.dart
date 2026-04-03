import 'package:go_router/go_router.dart';
import '../../features/auth/screens/sign_in_screen.dart';
import '../../features/auth/screens/sign_up_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/reset_password_screen.dart';
import '../../features/auth/screens/terms_screen.dart';
import '../../features/shell/main_shell.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/activity/screens/add_activity_screen.dart';
import '../../features/challenges/screens/challenges_screen.dart';
import '../../features/leaderboard/screens/leaderboard_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/statistics/screens/statistics_screen.dart';
import '../../features/ai_tips/screens/ai_tips_screen.dart';
import '../../features/calculator/screens/calculator_screen.dart';

class AppRouter {
  AppRouter._();

  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String terms = '/terms';
  static const String home = '/home';
  static const String addActivity = '/add-activity';
  static const String challenges = '/challenges';
  static const String leaderboard = '/leaderboard';
  static const String statistics = '/statistics';
  static const String profile = '/profile';
  static const String aiTips = '/ai-tips';
  static const String calculator = '/calculator';

  static final GoRouter router = GoRouter(
    initialLocation: signIn,
    routes: [
      GoRoute(
        path: signIn,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: signUp,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: resetPassword,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: terms,
        builder: (context, state) => const TermsScreen(),
      ),
      GoRoute(
        path: addActivity,
        builder: (context, state) => const AddActivityScreen(),
      ),
      GoRoute(
        path: aiTips,
        builder: (context, state) => const AiTipsScreen(),
      ),
      GoRoute(
        path: calculator,
        builder: (context, state) => const CalculatorScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: home,
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: challenges,
            builder: (context, state) => const ChallengesScreen(),
          ),
          GoRoute(
            path: leaderboard,
            builder: (context, state) => const LeaderboardScreen(),
          ),
          GoRoute(
            path: statistics,
            builder: (context, state) => const StatisticsScreen(),
          ),
          GoRoute(
            path: profile,
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
}
