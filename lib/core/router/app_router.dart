import 'package:go_router/go_router.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/get_started/get_started_screen.dart';
import '../../features/menu/main_menu_screen.dart';
import '../../features/game/game_screen.dart';
import '../../features/game_over/game_over_screen.dart';
import '../../features/achievements/achievements_screen.dart';
import '../../features/high_score/high_score_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/about/about_screen.dart';
import '../../features/privacy_policy/privacy_policy_screen.dart';

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/',           builder: (c, s) => const SplashScreen()),
      GoRoute(path: '/getstarted', builder: (c, s) => const GetStartedScreen()),
      GoRoute(path: '/menu',       builder: (c, s) => const MainMenuScreen()),
      GoRoute(path: '/game',       builder: (c, s) => const GameScreen()),
      GoRoute(
        path: '/gameover',
        builder: (c, s) {
          final score = int.tryParse(s.uri.queryParameters['score'] ?? '0') ?? 0;
          return GameOverScreen(score: score);
        },
      ),
      GoRoute(path: '/achievements', builder: (c, s) => const AchievementsScreen()),
      GoRoute(path: '/highscore',    builder: (c, s) => const HighScoreScreen()),
      GoRoute(path: '/settings',     builder: (c, s) => const SettingsScreen()),
      GoRoute(path: '/about',        builder: (c, s) => const AboutScreen()),
      GoRoute(path: '/privacy',      builder: (c, s) => const PrivacyPolicyScreen()),
    ],
  );
}
