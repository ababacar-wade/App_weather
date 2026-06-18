import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../presentation/providers/weather_provider.dart';
import '../../presentation/screens/welcome_screen.dart';
import '../../presentation/screens/loading_screen.dart';
import '../../presentation/screens/results_screen.dart';
import '../../presentation/screens/detail_screen.dart';
import '../../presentation/widgets/error_display.dart';
import '../../core/theme/theme_manager.dart';

/// Routeur principal de l'application.
/// Affiche l'écran correspondant à l'état courant du [WeatherProvider].
class AppRouter extends StatelessWidget {
  const AppRouter({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final screen = provider.currentScreen;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: ValueListenableBuilder<bool>(
        valueListenable: themeNotifier,
        builder: (context, isDarkMode, _) {
          return switch (screen) {
            AppScreen.welcome => const WelcomeScreen(key: ValueKey('welcome')),
            AppScreen.loading => const LoadingScreen(key: ValueKey('loading')),
            AppScreen.results => const ResultsScreen(key: ValueKey('results')),
            AppScreen.detail => const DetailScreen(key: ValueKey('detail')),
            AppScreen.error => ErrorDisplay(
                key: const ValueKey('error'),
                message: provider.errorMessage ?? "Une erreur est survenue.",
                onRetry: () => provider.retry(),
                onBack: () => provider.goToWelcome(),
                isDarkMode: isDarkMode,
              ),
          };
        },
      ),
    );
  }
}
