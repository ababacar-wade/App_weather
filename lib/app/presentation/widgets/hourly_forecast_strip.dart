import 'package:flutter/material.dart';
import 'package:weather_app/app/core/theme/color_schemes.dart';
import 'package:weather_app/app/presentation/widgets/glass_card.dart';

class HourlyForecastStrip extends StatelessWidget {
  final bool isDarkMode;
  const HourlyForecastStrip({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    final cardColor  = isDarkMode
        ? AppColors.darkSurfaceCard.withOpacity(0.6)
        : AppColors.lightSurfaceCard.withOpacity(0.85);
    final timeColor  = isDarkMode ? AppColors.darkTextHint    : AppColors.lightTextHint;
    final tempColor  = isDarkMode ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: List.generate(10, (index) {
          final isSunny = index % 2 == 0;
          final isNow = index == 0;
          return Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: GlassCard(
              blur: 25,
              borderRadius: 24,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
              bgColor: isNow 
                  ? (isDarkMode ? AppColors.blueAccent.withValues(alpha: 0.3) : AppColors.warmOrange.withValues(alpha: 0.3))
                  : cardColor,
              child: Column(
                children: [
                  Text(
                    isNow ? 'Maintenant' : '${index + 9}:00',
                    style: TextStyle(
                      color: isNow ? tempColor : timeColor, 
                      fontSize: 12,
                      fontWeight: isNow ? FontWeight.w800 : FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Icon(
                    isSunny ? Icons.wb_sunny_rounded : Icons.cloud_rounded,
                    color: isSunny ? AppColors.warmOrange : AppColors.blueAccent,
                    size: 26,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${20 + index}°',
                    style: TextStyle(
                      color: tempColor,
                      fontWeight: FontWeight.w900,
                      fontSize: 20,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
