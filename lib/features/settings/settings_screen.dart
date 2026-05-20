import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/audio/audio_service.dart';
import '../../shared/providers/settings_provider.dart';
import '../../shared/widgets/cosmic_bg.dart';
import '../../shared/widgets/star_particle.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final audio = context.read<AudioService>();

    return Scaffold(
      body: CosmicBg(
        imagePath: 'assets/images/bg_menu.png',
        overlayOpacity: 0.40,
        child: Stack(
          children: [
            const StarParticlesOverlay(count: 15),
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
                          'SETTINGS',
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

                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      children: [
                        _SectionLabel('Audio'),

                        _SettingsTile(
                          icon: Icons.music_note_rounded,
                          label: 'Background Music',
                          subtitle: settings.musicOn ? 'On' : 'Off',
                          trailing: Switch(
                            value: settings.musicOn,
                            onChanged: (_) {
                              settings.toggleMusic();
                              audio.toggleMusic();
                            },
                            activeColor: const Color(0xFFB39DDB),
                          ),
                        ).animate(delay: 100.ms).fade(duration: 400.ms),

                        _SettingsTile(
                          icon: Icons.volume_up_rounded,
                          label: 'Music Volume',
                          trailing: SizedBox(
                            width: 120,
                            child: Slider(
                              value: settings.musicVol,
                              onChanged: (v) {
                                settings.setMusicVol(v);
                                audio.setMusicVolume(v);
                              },
                              activeColor: const Color(0xFFB39DDB),
                              inactiveColor: Colors.white24,
                            ),
                          ),
                        ).animate(delay: 150.ms).fade(duration: 400.ms),

                        _SettingsTile(
                          icon: Icons.auto_awesome_rounded,
                          label: 'Sound Effects',
                          subtitle: settings.sfxOn ? 'On' : 'Off',
                          trailing: Switch(
                            value: settings.sfxOn,
                            onChanged: (_) {
                              settings.toggleSfx();
                              audio.toggleSfx();
                            },
                            activeColor: const Color(0xFFB39DDB),
                          ),
                        ).animate(delay: 200.ms).fade(duration: 400.ms),

                        _SettingsTile(
                          icon: Icons.tune_rounded,
                          label: 'SFX Volume',
                          trailing: SizedBox(
                            width: 120,
                            child: Slider(
                              value: settings.sfxVol,
                              onChanged: (v) {
                                settings.setSfxVol(v);
                                audio.setSfxVolume(v);
                              },
                              activeColor: const Color(0xFF87CEEB),
                              inactiveColor: Colors.white24,
                            ),
                          ),
                        ).animate(delay: 250.ms).fade(duration: 400.ms),

                        const SizedBox(height: 24),
                        _SectionLabel('Info'),

                        _SettingsTile(
                          icon: Icons.info_outline_rounded,
                          label: 'About',
                          trailing: const Icon(Icons.chevron_right_rounded,
                              color: Colors.white38),
                          onTap: () => context.push('/about'),
                        ).animate(delay: 300.ms).fade(duration: 400.ms),

                        _SettingsTile(
                          icon: Icons.privacy_tip_rounded,
                          label: 'Privacy Policy',
                          trailing: const Icon(Icons.chevron_right_rounded,
                              color: Colors.white38),
                          onTap: () => context.push('/privacy'),
                        ).animate(delay: 350.ms).fade(duration: 400.ms),

                        const SizedBox(height: 40),

                        Center(
                          child: Text(
                            'v1.0.0 · Orom Vtin',
                            style: TextStyle(
                              color: Colors.white24,
                              fontSize: 11,
                              fontFamily: 'Nunito',
                            ),
                          ),
                        ).animate(delay: 400.ms).fade(duration: 400.ms),

                        const SizedBox(height: 20),
                      ],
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

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: Color(0xFFB39DDB),
          fontFamily: 'Nunito',
          fontWeight: FontWeight.w700,
          fontSize: 12,
          letterSpacing: 2,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final Widget trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.label,
    required this.trailing,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFADD8E6), size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: const TextStyle(
                        color: Colors.white38,
                        fontFamily: 'Nunito',
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
