import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/color_schemes.dart';
import '../../core/theme/theme_manager.dart';
import '../providers/weather_provider.dart';
import '../widgets/fade_in_up.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _pulseAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.12).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _glowAnimation = Tween<double>(begin: 8.0, end: 30.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final now = DateTime.now();
    final jours = [
      'Lundi','Mardi','Mercredi','Jeudi','Vendredi','Samedi','Dimanche'
    ];
    final mois = [
      'janvier','février','mars','avril','mai','juin',
      'juillet','août','septembre','octobre','novembre','décembre'
    ];

    final dateStr =
        '${jours[now.weekday - 1]} ${now.day} ${mois[now.month - 1]}';

    return ValueListenableBuilder<bool>(
      valueListenable: themeNotifier,
      builder: (context, isDark, _) {

        final bg = isDark
            ? const Color(0xFF0B111F)
            : const Color(0xFFEAF2FF);

        final bg2 = isDark
            ? const Color(0xFF0D1B2A)
            : const Color(0xFFD0E4FF);

        final textPrimary =
            isDark ? Colors.white : const Color(0xFF1A1A1A);

        final textHint =
            isDark ? Colors.white70 : Colors.black54;

        final accent = isDark
            ? AppColors.blueAccent
            : AppColors.warmOrange;

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [bg, bg2],
              ),
            ),
            child: Stack(
              children: [

                /// Theme Toggle
                Positioned(
                  top: 16,
                  right: 16,
                  child: SafeArea(
                    child: IconButton(
                      onPressed: () =>
                          themeNotifier.value = !isDark,
                      icon: Icon(
                        isDark
                            ? Icons.light_mode_rounded
                            : Icons.dark_mode_rounded,
                        color: textPrimary,
                      ),
                    ),
                  ),
                ),

                /// Main Content
                SafeArea(
                  child: Center(
                    child: Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [

                          const Spacer(flex: 2),

                          /// Animated Orb (Glow + Pulse)
                          AnimatedBuilder(
                            animation: _controller,
                            builder: (context, child) {
                              return Stack(
                                alignment: Alignment.center,
                                children: [

                                  /// Glow
                                  Container(
                                    width: 140,
                                    height: 140,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: accent.withOpacity(0.4),
                                          blurRadius:
                                              _glowAnimation.value,
                                          spreadRadius:
                                              _glowAnimation.value / 2,
                                        ),
                                      ],
                                    ),
                                  ),

                                  /// Main Circle
                                  Transform.scale(
                                    scale:
                                        _pulseAnimation.value,
                                    child: Container(
                                      width: 110,
                                      height: 110,
                                      decoration:
                                          BoxDecoration(
                                        shape:
                                            BoxShape.circle,
                                        gradient:
                                            LinearGradient(
                                          colors: [
                                            accent,
                                            accent
                                                .withOpacity(
                                                    0.7),
                                          ],
                                          begin:
                                              Alignment.topLeft,
                                          end: Alignment
                                              .bottomRight,
                                        ),
                                      ),
                                      child: const Center(
                                        child: Text(
                                          '☀️',
                                          style: TextStyle(
                                              fontSize:
                                                  40),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),

                          const SizedBox(height: 50),

                          FadeInUp(
                            delay: const Duration(
                                milliseconds: 200),
                            child: Text(
                              '24°',
                              style: TextStyle(
                                fontSize: 96,
                                fontWeight:
                                    FontWeight.w900,
                                color: textPrimary,
                                letterSpacing: -3,
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          FadeInUp(
                            delay: const Duration(
                                milliseconds: 400),
                            child: Text(
                              'Partiellement nuageux',
                              style: TextStyle(
                                fontSize: 18,
                                color: textPrimary,
                              ),
                            ),
                          ),

                          const SizedBox(height: 6),

                          FadeInUp(
                            delay: const Duration(
                                milliseconds: 500),
                            child: Text(
                              dateStr,
                              style: TextStyle(
                                fontSize: 13,
                                color: textHint,
                              ),
                            ),
                          ),

                          const Spacer(flex: 3),

                          FadeInUp(
                            delay: const Duration(
                                milliseconds: 700),
                            child: GestureDetector(
                              onTap: () => context
                                  .read<WeatherProvider>()
                                  .fetchCitiesWeather(),
                              child: Container(
                                width: double.infinity,
                                height: 58,
                                decoration:
                                    BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(
                                          32),
                                  gradient:
                                      const LinearGradient(
                                    colors: [
                                      Color(0xFF4FACFE),
                                      Color(0xFF00F2FE),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: accent
                                          .withOpacity(
                                              0.4),
                                      blurRadius: 16,
                                      offset:
                                          const Offset(
                                              0, 6),
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Text(
                                    'Explorez la météo',
                                    style: TextStyle(
                                      color:
                                          Colors.white,
                                      fontSize: 16,
                                      fontWeight:
                                          FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}