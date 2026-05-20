import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:provider/provider.dart';
import 'core/audio/audio_service.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'shared/providers/game_provider.dart';
import 'shared/providers/settings_provider.dart';
import 'shared/providers/achievements_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize background audio service so music persists
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.mariacabisca.nebulynn.audio',
    androidNotificationChannelName: 'Nebulynn Music',
    androidNotificationOngoing: true,
    androidStopForegroundOnPause: true,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()..init()),
        ChangeNotifierProvider(create: (_) => GameProvider()),
        ChangeNotifierProvider(create: (_) => AchievementsProvider()..init()),
        ChangeNotifierProvider(create: (_) => AudioService()..initAudio()),
      ],
      child: const NebulynnApp(),
    ),
  );
}

class NebulynnApp extends StatelessWidget {
  const NebulynnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'NebulynN',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
