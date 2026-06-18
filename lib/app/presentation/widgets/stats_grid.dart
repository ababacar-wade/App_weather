import 'package:flutter/material.dart';
import 'package:weather_app/app/core/theme/color_schemes.dart';
import 'package:weather_app/app/presentation/widgets/glass_card.dart';

class StatsGrid extends StatelessWidget {
  final bool isDarkMode;
  final Map<String, dynamic>? weather;

  const StatsGrid({super.key, required this.isDarkMode, this.weather});

  @override
  Widget build(BuildContext context) {
    final cardColor  = isDarkMode
        ? AppColors.darkSurfaceCard.withOpacity(0.7)
        : AppColors.lightSurfaceCard.withOpacity(0.85);
    final labelColor = isDarkMode ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final valueColor = isDarkMode ? AppColors.darkTextPrimary   : AppColors.lightTextPrimary;
    final iconColor  = isDarkMode ? AppColors.blueAccent : AppColors.warmOrange;

    final humidity   = weather != null ? '${weather!['main']['humidity']}%'   : '--';
    final wind       = weather != null ? '${(weather!['wind']['speed'] as num).round()} km/h' : '--';
    final visibility = weather != null ? '${((weather!['visibility'] as num) / 1000).round()} km' : '--';
    final feelsLike  = weather != null ? '${(weather!['main']['feels_like'] as num).round()}°'  : '--';

    final stats = [
      {'title': 'Humidité',   'value': humidity,   'icon': Icons.water_drop_outlined},
      {'title': 'Vent',       'value': wind,        'icon': Icons.air},
      {'title': 'Visibilité', 'value': visibility,  'icon': Icons.visibility_outlined},
      {'title': 'Ressenti',   'value': feelsLike,   'icon': Icons.thermostat},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return GlassCard(
          blur: 25,
          borderRadius: 24,
          bgColor: cardColor,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(stat['icon'] as IconData, color: iconColor, size: 22),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (stat['title'] as String).toUpperCase(),
                    style: TextStyle(
                      color: labelColor, 
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    stat['value'] as String,
                    style: TextStyle(
                      color: valueColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
