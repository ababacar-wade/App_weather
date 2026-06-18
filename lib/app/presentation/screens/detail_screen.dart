import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'package:weather_app/app/core/theme/color_schemes.dart';
import 'package:weather_app/app/core/theme/theme_manager.dart';
import 'package:weather_app/app/data/models/city_model.dart';
import 'package:weather_app/app/presentation/providers/weather_provider.dart';
import 'package:weather_app/app/presentation/widgets/fade_in_up.dart';
import 'package:weather_app/app/presentation/widgets/hourly_forecast_strip.dart';
import 'package:weather_app/app/presentation/widgets/stats_grid.dart';

class DetailScreen extends StatefulWidget {
  final CityModel? city;
  final Map<String, dynamic>? weather;

  const DetailScreen({
    super.key,
    this.city,
    this.weather,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {

  Future<void> _openInGoogleMaps() async {
    Uri uri;

    final lat = widget.city?.lat;
    final lon = widget.city?.lon;

    if (lat != null && lon != null) {
      uri = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$lat,$lon',
      );
    } else {
      final query = Uri.encodeComponent(
        '${widget.city?.name ?? "Dakar"}, ${widget.city?.country ?? "Senegal"}',
      );
      uri = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$query',
      );
    }

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Impossible d'ouvrir Google Maps"),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final temp = widget.weather != null
        ? (widget.weather!['main']['temp'] as num).round()
        : 28;

    final condition = widget.weather != null
        ? widget.weather!['weather'][0]['main']
        : "Sunny";

    final cityName = widget.city?.name ?? "Dakar";
    final country = widget.city?.country ?? "Senegal";
    final imagePath = widget.city?.imagePath ?? "assets/images/dk.jpg";

    return ValueListenableBuilder<bool>(
      valueListenable: themeNotifier,
      builder: (context, isDarkMode, _) {

        final bgColor = isDarkMode
            ? AppColors.darkBackground
            : AppColors.lightBackground;

        final textColor = isDarkMode
            ? AppColors.darkTextPrimary
            : AppColors.lightTextPrimary;

        return Scaffold(
          backgroundColor: bgColor,
          body: Stack(
            children: [

              /// Background Image
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.55,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.6),
                          Colors.black.withValues(alpha: 0.2),
                          bgColor,
                        ],
                        stops: const [0.0, 0.4, 1.0],
                      ),
                    ),
                  ),
                ),
              ),

              /// Content
              SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// Top Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildGlassButton(
                            icon: Icons.arrow_back_rounded,
                            onPressed: () {
                              if (Navigator.of(context).canPop()) {
                                Navigator.of(context).pop();
                              } else {
                                context.read<WeatherProvider>().goToResults();
                              }
                            },
                          ),
                          _buildGlassButton(
                            icon: isDarkMode
                                ? Icons.light_mode_rounded
                                : Icons.dark_mode_rounded,
                            onPressed: () => themeNotifier.value = !themeNotifier.value,
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      /// Google Maps Link
                      GestureDetector(
                        onTap: _openInGoogleMaps,
                        child: Row(
                          children: const [
                            Icon(Icons.location_on, color: Colors.redAccent),
                            SizedBox(width: 8),
                            Text(
                              "Voir sur Google Maps",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),

                      /// Country and city
                      FadeInUp(
                        delay: const Duration(milliseconds: 200),
                        child: Text(
                          "${country.substring(0, 2).toUpperCase()}  •  $country",
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),

                      FadeInUp(
                        delay: const Duration(milliseconds: 300),
                        child: Text(
                          cityName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 48,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1.5,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// Temperature & condition
                      FadeInUp(
                        delay: const Duration(milliseconds: 400),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "$temp°",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 100,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -4,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  condition.toUpperCase(),
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.9),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  "Aujourd'hui",
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.7),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),

                      /// Stats Grid
                      FadeInUp(
                        delay: const Duration(milliseconds: 500),
                        child: StatsGrid(
                          isDarkMode: isDarkMode,
                          weather: widget.weather,
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// Hourly Forecast
                      FadeInUp(
                        delay: const Duration(milliseconds: 600),
                        child: Text(
                          "Prévisions horaires",
                          style: TextStyle(
                            color: textColor,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      FadeInUp(
                        delay: const Duration(milliseconds: 700),
                        child: HourlyForecastStrip(
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// Map Section
                      FadeInUp(
                        delay: const Duration(milliseconds: 800),
                        child: Text(
                          "Localisation",
                          style: TextStyle(
                            color: textColor,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      FadeInUp(
                        delay: const Duration(milliseconds: 900),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Container(
                            height: 250,
                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? Colors.white.withValues(alpha: 0.05)
                                  : Colors.black.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: FlutterMap(
                              options: MapOptions(
                                initialCenter: LatLng(
                                  widget.city?.lat ?? 14.6928,
                                  widget.city?.lon ?? -17.4467,
                                ),
                                initialZoom: 12,
                                interactionOptions: const InteractionOptions(
                                  flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
                                ),
                              ),
                              children: [
                                TileLayer(
                                  urlTemplate: isDarkMode
                                      ? 'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png'
                                      : 'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png',
                                  subdomains: const ['a','b','c'],
                                  userAgentPackageName: 'com.ababacar.weather_app',
                                ),
                                MarkerLayer(
                                  markers: [
                                    Marker(
                                      point: LatLng(
                                        widget.city?.lat ?? 14.6928,
                                        widget.city?.lon ?? -17.4467,
                                      ),
                                      width: 80,
                                      height: 80,
                                      child: Column(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                            decoration: BoxDecoration(
                                              color: Theme.of(context).colorScheme.primary,
                                              borderRadius: BorderRadius.circular(12),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black.withValues(alpha: 0.2),
                                                  blurRadius: 8,
                                                  offset: const Offset(0,4),
                                                ),
                                              ],
                                            ),
                                            child: Text(
                                              "$temp°",
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w900,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                          Icon(
                                            Icons.location_on_rounded,
                                            color: Theme.of(context).colorScheme.primary,
                                            size: 40,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGlassButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        color: Colors.white.withValues(alpha: 0.15),
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}