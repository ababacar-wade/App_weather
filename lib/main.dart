import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app/core/navigation/app_router.dart';
import 'app/core/theme/app_theme.dart';
import 'app/core/theme/theme_manager.dart';
import 'app/presentation/providers/weather_provider.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherProvider(),
      child: ValueListenableBuilder<bool>(
        valueListenable: themeNotifier,
        builder: (context, isDarkMode, _) => MaterialApp(
          title: 'Weather App',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: const AppRouter(),
        ),
      ),
    );
  }
}
