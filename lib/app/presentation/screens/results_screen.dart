import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/app/core/theme/color_schemes.dart';
import 'package:weather_app/app/core/theme/theme_manager.dart';
import 'package:weather_app/app/presentation/providers/weather_provider.dart';
import 'package:weather_app/app/presentation/screens/detail_screen.dart';
import 'package:weather_app/app/presentation/widgets/city_card.dart';
import 'package:weather_app/app/presentation/widgets/fade_in_up.dart';
import 'package:weather_app/app/presentation/widgets/error_display.dart';
import 'package:weather_app/app/data/data_sources/city_data.dart';
import 'package:weather_app/app/data/services/weather_service.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final WeatherService _weatherService = WeatherService();
  final List<Map<String, dynamic>> _weatherData = [];
  bool _isLoading = true;
  bool _isFinished = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
       duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutSine,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final preloaded = context.read<WeatherProvider>().citiesWeather;
      if (preloaded.isNotEmpty) {
        setState(() {
          _weatherData.addAll(preloaded);
          _isLoading = false;
        });
      } else {
        _fetchAllWeather();
      }
    });
  }

  Future<void> _fetchAllWeather() async {
    try {
      for (var city in CityData.cities) {
        final data = await _weatherService.fetchWeather(city.lat, city.lon);
        _weatherData.add(data);
      }
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = e.toString();
        });
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: themeNotifier,
      builder: (context, isDarkMode, _) {
        final bgColor      = isDarkMode ? AppColors.darkBackground  : AppColors.lightBackground;
        final textColor    = isDarkMode ? AppColors.darkTextPrimary  : AppColors.lightTextPrimary;
        final subtitleColor = isDarkMode ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              onPressed: () => context.read<WeatherProvider>().goToWelcome(),
              icon: Icon(Icons.arrow_back_rounded, color: textColor),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  themeNotifier.value = !themeNotifier.value;
                },
                icon: Icon(
                  isDarkMode ? Icons.light_mode : Icons.dark_mode,
                  color: textColor,
                ),
              )
            ],
          ),
          body: _errorMessage != null
              ? ErrorDisplay(
                  message: _errorMessage!,
                  onRetry: () {
                    setState(() {
                      _errorMessage = null;
                      _isLoading = true;
                      _weatherData.clear();
                    });
                    _fetchAllWeather();
                  },
                  onBack: () => context.read<WeatherProvider>().goToWelcome(),
                  isDarkMode: isDarkMode,
                )
              : _isLoading
                  ? Center(child: CircularProgressIndicator(color: isDarkMode ? AppColors.blueAccent : AppColors.warmOrange))
              : SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      Center(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 800),
                          switchInCurve: Curves.easeOutQuart,
                          transitionBuilder: (Widget child, Animation<double> animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.2),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: !_isFinished
                              ? Column(
                                  key: const ValueKey('gauge'),
                                  children: [
                                    TweenAnimationBuilder<double>(
                                      tween: Tween(begin: 0, end: 1),
                                      duration: const Duration(seconds: 4),
                                      builder: (context, value, child) {
                                        return Column(
                                          children: [
                                            Text(
                                              value < 1.0 
                                                ? "Synchronisation des données..." 
                                                : "Synchronisation terminée",
                                              style: TextStyle(
                                                color: subtitleColor,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                            const SizedBox(height: 16),
                                            SizedBox(
                                              width: 240,
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(12),
                                                child: LinearProgressIndicator(
                                                  value: value,
                                                  backgroundColor: textColor.withValues(alpha: 0.08),
                                                  color: isDarkMode ? AppColors.blueAccent : AppColors.warmOrange,
                                                  minHeight: 8,
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                      onEnd: () {
                                        setState(() {
                                          _isFinished = true;
                                        });
                                      },
                                    ),
                                  ],
                                )
                              : Material(
                                  key: const ValueKey('button'),
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap: () {
                                      context.read<WeatherProvider>().fetchCitiesWeather();
                                    },
                                    borderRadius: BorderRadius.circular(32),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                                      decoration: BoxDecoration(
                                        gradient: isDarkMode ? AppColors.darkAccentGradient : AppColors.warmAccentGradient,
                                        borderRadius: BorderRadius.circular(32),
                                        boxShadow: [
                                          BoxShadow(
                                            color: (isDarkMode ? AppColors.blueAccent : AppColors.warmOrange).withValues(alpha: 0.3),
                                            blurRadius: 24,
                                            offset: const Offset(0, 10),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(Icons.refresh_rounded, color: Colors.white, size: 22),
                                          const SizedBox(width: 14),
                                          const Text(
                                            'Recommencer',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 17,
                                              fontWeight: FontWeight.w800,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 48),
                      FadeInUp(
                        delay: const Duration(milliseconds: 100),
                        child: Text(
                          'Météo',
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.w900,
                            color: textColor,
                            letterSpacing: -1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      FadeInUp(
                        delay: const Duration(milliseconds: 300),
                        child: Text(
                          'Découvrez les villes du Sénégal',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: subtitleColor,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: CityData.cities.length,
                        itemBuilder: (context, index) {
                          final city = CityData.cities[index];
                          final weather = _weatherData[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 30.0),
                            child: FadeInUp(
                              delay: Duration(milliseconds: 600 + (index * 100)),
                              child: AnimatedBuilder(
                                animation: _animation,
                                builder: (context, child) {
                                  return Transform.translate(
                                    offset: Offset(0, 15 * _animation.value),
                                    child: child,
                                  );
                                },
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DetailScreen(
                                          city: city,
                                          weather: weather,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Citycard(
                                    isDarkMode: isDarkMode,
                                    city: city,
                                    weather: weather,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
