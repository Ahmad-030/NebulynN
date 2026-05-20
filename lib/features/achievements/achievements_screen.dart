import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../../shared/providers/achievements_provider.dart';
import '../../shared/widgets/cosmic_bg.dart';
import '../../shared/widgets/star_particle.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final achievements = context.watch<AchievementsProvider>();
    final unlocked = achievements.unlockedCount;
    final total = achievements.achievements.length;

    return Scaffold(
      body: CosmicBg(
        imagePath: 'assets/images/bg_menu.png',
        overlayOpacity: 0.40,
        child: Stack(
          children: [
            const StarParticlesOverlay(count: 20),
            SafeArea(
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => context.pop(),
                          icon: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white70),
                        ),
                        const Spacer(),
                        Text(
                          'ACHIEVEMENTS',
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                fontSize: 18,
                                letterSpacing: 2,
                              ),
                        ),
                        const Spacer(),
                        const SizedBox(width: 48),
                      ],
                    ),
                  ).animate().fade(duration: 500.ms),

                  // Progress
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        Text(
                          '$unlocked / $total Unlocked',
                          style: const TextStyle(
                            color: Color(0xFFFFD700),
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: unlocked / total,
                            backgroundColor: Colors.white12,
                            valueColor: const AlwaysStoppedAnimation(Color(0xFFFFD700)),
                            minHeight: 8,
                          ),
                        ),
                      ],
                    ),
                  ).animate(delay: 200.ms).fade(duration: 500.ms),

                  const SizedBox(height: 16),

                  // Achievement list
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: achievements.achievements.length,
                      itemBuilder: (context, i) {
                        final ach = achievements.achievements[i];
                        return _AchievementTile(
                          achievement: ach,
                          index: i,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AchievementTile extends StatelessWidget {
  final Achievement achievement;
  final int index;

  const _AchievementTile({required this.achievement, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: achievement.unlocked ? Colors.white : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: achievement.unlocked
              ? const Color(0xFFFFD700).withOpacity(0.5)
              : Colors.white12,
        ),
        boxShadow: achievement.unlocked
            ? [
                BoxShadow(
                  color: const Color(0xFFFFD700).withOpacity(0.12),
                  blurRadius: 12,
                ),
              ]
            : [],
      ),
      child: Row(
        children: [
          // Icon / lottie
          SizedBox(
            width: 56,
            height: 56,
            child: achievement.unlocked
                ? Lottie.asset(
                    'assets/lottie/success_check.json',
                    repeat: false,
                    fit: BoxFit.contain,
                  )
                : Center(
                    child: Text(
                      achievement.icon,
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.white.withOpacity(0.25),
                      ),
                    ),
                  ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement.title,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: achievement.unlocked ? Colors.white : Colors.white38,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  achievement.description,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 12,
                    color: achievement.unlocked ? Colors.white60 : Colors.white24,
                  ),
                ),
              ],
            ),
          ),

          if (achievement.unlocked)
            const Icon(Icons.check_circle_rounded, color: Color(0xFFFFD700), size: 22),
        ],
      ),
    )
        .animate(delay: Duration(milliseconds: 100 + index * 80))
        .fade(duration: 500.ms)
        .slideX(begin: 0.15, end: 0, duration: 500.ms);
  }
}
