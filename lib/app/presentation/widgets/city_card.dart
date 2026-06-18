import 'package:flutter/material.dart';
import 'package:weather_app/app/core/theme/color_schemes.dart';
import 'package:weather_app/app/presentation/widgets/glass_card.dart';
import 'package:weather_app/app/data/models/city_model.dart';
import 'package:intl/intl.dart';

class Citycard extends StatelessWidget {
  final bool isDarkMode;
  final CityModel city;
  final Map<String, dynamic> weather;

  const Citycard({
    super.key,
    required this.isDarkMode,
    required this.city,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final textColor     = isDarkMode ? AppColors.darkTextPrimary   : AppColors.lightTextPrimary;
    final subtitleColor = isDarkMode ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final glassColor    = isDarkMode
        ? AppColors.darkSurfaceCard.withValues(alpha: 0.7)
        : Colors.white.withValues(alpha: 0.6);

    final temp = (weather['main']['temp'] as num).round();
    final condition = weather['weather'][0]['main'];
    final time = DateFormat('h:mm a').format(DateTime.now());

    return GlassCard(
      blur: 20.0,
      borderRadius: 30.0,
      bgColor: glassColor,
      child: Column(
        children: [
          // Image Section with Premium Overlays
          Container(
            height: 280,
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              image: DecorationImage(
                image: AssetImage(city.imagePath),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                // Bottom Gradient for Readability
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                        stops: const [0.6, 1.0],
                      ),
                    ),
                  ),
                ),
                
                // Condition Tag with Blur
                Positioned(
                  top: 16,
                  right: 16,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      color: Colors.white.withValues(alpha: 0.2),
                      child: Text(
                        condition,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
                
                // Temperature
                Positioned(
                  bottom: 24,
                  left: 24,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "$temp°",
                        style: const TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Information Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isDarkMode ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          city.country.substring(0, 2).toUpperCase(),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            color: textColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              city.name,
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: textColor,
                                letterSpacing: -0.5,
                              ),
                            ),
                            Text(
                              city.country,
                              style: TextStyle(
                                fontSize: 14,
                                color: subtitleColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? AppColors.darkTextHint : AppColors.lightTextHint,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
