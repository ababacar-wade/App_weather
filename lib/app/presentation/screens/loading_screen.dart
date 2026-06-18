import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/color_schemes.dart';
import '../../core/theme/theme_manager.dart';
import '../../data/data_sources/city_data.dart';
import '../providers/weather_provider.dart';
import '../widgets/glass_card.dart';
import '../widgets/fade_in_up.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with TickerProviderStateMixin {
  // 3 anneaux de pulsation (radar)
  late final List<AnimationController> _ringControllers;
  late final List<Animation<double>> _ringScales;
  late final List<Animation<double>> _ringOpacities;

  // Anneau rotatif
  late final AnimationController _rotationController;

  // Pulsation de l'icône centrale
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  // Stream de récupération de données — généré depuis CityData
  late final List<String> _steps;
  late final List<bool> _completed;
  int _activeStep = 0;

  @override
  void initState() {
    super.initState();

    _steps = [
      'Connexion au serveur météo...',
      ...CityData.cities.map((c) => 'Récupération météo de ${c.name}...'),
    ];
    _completed = List.filled(_steps.length, false);

    // Anneaux radar — 3 contrôleurs décalés de 666ms chacun
    _ringControllers = List.generate(
      3,
      (_) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 2000),
      ),
    );
    _ringScales = _ringControllers
        .map((c) => Tween<double>(begin: 0.4, end: 2.2).animate(
              CurvedAnimation(parent: c, curve: Curves.easeOut),
            ))
        .toList();
    _ringOpacities = _ringControllers
        .map((c) => Tween<double>(begin: 0.7, end: 0.0).animate(
              CurvedAnimation(parent: c, curve: Curves.easeOut),
            ))
        .toList();

    for (int i = 0; i < 3; i++) {
      Future.delayed(Duration(milliseconds: i * 666), () {
        if (mounted) _ringControllers[i].repeat();
      });
    }

    // Anneau rotatif
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    // Pulsation centrale
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.90, end: 1.10).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _runStepStream();
  }

  void _runStepStream() {
    for (int i = 0; i < _steps.length; i++) {
      Future.delayed(Duration(milliseconds: i * 1100), () {
        if (mounted) setState(() => _activeStep = i);
      });
      Future.delayed(Duration(milliseconds: i * 1100 + 850), () {
        if (mounted) setState(() => _completed[i] = true);
      });
    }
  }

  @override
  void dispose() {
    for (final c in _ringControllers) {
      c.dispose();
    }
    _rotationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = context.select<WeatherProvider, String>(
      (p) => p.searchQuery,
    );

    return ValueListenableBuilder<bool>(
      valueListenable: themeNotifier,
      builder: (context, isDarkMode, _) {
        final bg1 = isDarkMode
            ? AppColors.darkBackground
            : AppColors.lightBackground;
        final bg2 = isDarkMode
            ? AppColors.darkSurface
            : AppColors.warmBeigeDark;
        final textColor = isDarkMode
            ? AppColors.darkTextPrimary
            : AppColors.lightTextPrimary;
        final cardColor = isDarkMode
            ? AppColors.darkSurfaceCard.withOpacity(0.75)
            : Colors.white.withOpacity(0.6);
        final accent = isDarkMode ? AppColors.blueAccent : AppColors.warmOrange;
        final done   = isDarkMode ? AppColors.blueBright : AppColors.warmGold;

        return Scaffold(
          backgroundColor: bg1,
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [bg1, bg2],
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ── Icône avec anneaux radar + rotation ──
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Anneaux de pulsation
                        ...List.generate(
                          3,
                          (i) => AnimatedBuilder(
                            animation: _ringControllers[i],
                            builder: (_, __) => Transform.scale(
                              scale: _ringScales[i].value,
                              child: Opacity(
                                opacity: _ringOpacities[i].value,
                                child: Container(
                                  width: 90,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: accent.withOpacity(0.8),
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Anneau rotatif — arc dégradé via CustomPainter
                        AnimatedBuilder(
                          animation: _rotationController,
                          builder: (_, __) => Transform.rotate(
                            angle: _rotationController.value * 2 * math.pi,
                            child: SizedBox(
                              width: 130,
                              height: 130,
                              child: CustomPaint(painter: _ArcPainter(accent)),
                            ),
                          ),
                        ),

                        // Icône centrale pulsante dans GlassCard
                        ScaleTransition(
                          scale: _pulseAnimation,
                          child: GlassCard(
                            borderRadius: 50,
                            blur: 20,
                            bgColor: accent.withOpacity(isDarkMode ? 0.25 : 0.15),
                            padding: const EdgeInsets.all(20),
                            child: Icon(
                              Icons.wb_sunny_rounded,
                              size: 52,
                              color: accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ── Label de chargement ──
                  if (query.isNotEmpty)
                    FadeInUp(
                      child: Text(
                        query,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),

                  const SizedBox(height: 28),

                  // ── Stream de récupération de données ──
                  FadeInUp(
                    delay: const Duration(milliseconds: 300),
                    child: GlassCard(
                      borderRadius: 20,
                      blur: 15,
                      bgColor: cardColor,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.78,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(_steps.length, (i) {
                            if (i > _activeStep) return const SizedBox.shrink();

                            final isDone   = _completed[i];
                            final isActive = i == _activeStep && !isDone;

                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: FadeInUp(
                                duration: const Duration(milliseconds: 350),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: isDone
                                          ? Icon(Icons.check_circle,
                                              color: done, size: 18)
                                          : isActive
                                              ? SizedBox(
                                                  width: 14,
                                                  height: 14,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                    color: accent,
                                                  ),
                                                )
                                              : const SizedBox.shrink(),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      _steps[i],
                                      style: TextStyle(
                                        color: isDone
                                            ? done
                                            : isActive
                                                ? accent
                                                : textColor.withOpacity(0.45),
                                        fontSize: 13,
                                        fontWeight: isActive
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Arc dégradé tournant — couleur adaptée au thème.
class _ArcPainter extends CustomPainter {
  final Color color;
  const _ArcPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 2;
    final rect   = Rect.fromCircle(center: center, radius: radius);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        colors: [Colors.transparent, color],
        stops: const [0.0, 1.0],
      ).createShader(rect);

    canvas.drawArc(rect, 0, 2 * math.pi * (5 / 6), false, paint);
  }

  @override
  bool shouldRepaint(_ArcPainter old) => old.color != color;
}
