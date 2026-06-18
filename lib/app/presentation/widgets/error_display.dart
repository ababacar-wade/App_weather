import 'package:flutter/material.dart';
import 'package:weather_app/app/core/theme/color_schemes.dart';
import 'fade_in_up.dart';
import 'glass_card.dart';

class ErrorDisplay extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final VoidCallback? onBack;
  final bool isDarkMode;

  const ErrorDisplay({
    super.key,
    required this.message,
    required this.onRetry,
    this.onBack,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isDarkMode ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final subtitleColor = isDarkMode ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final accentColor = isDarkMode ? AppColors.blueAccent : AppColors.warmOrange;
    final cardBg = isDarkMode 
        ? AppColors.darkSurfaceCard.withValues(alpha: 0.8) 
        : Colors.white.withValues(alpha: 0.8);

    return Material(
      color: Colors.transparent,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: FadeInUp(
            duration: const Duration(milliseconds: 600),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Minimalist and professional icon container
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: isDarkMode ? AppColors.navyMedium : AppColors.lightSurface,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: accentColor.withValues(alpha: 0.2),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.error_outline_rounded,
                    size: 58,
                    color: accentColor,
                  ),
                ),
                const SizedBox(height: 32),
                
                GlassCard(
                  borderRadius: 28,
                  blur: 25,
                  bgColor: cardBg,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Oups ! Quelque chose a mal tourné",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: textColor,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        // Clean French translation for technical errors
                        message.contains('Failed to load') || message.contains('Échec') 
                            ? "Nous n'avons pas pu récupérer les données météo. Vérifiez votre connexion internet et essayez de nouveau."
                            : message,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: subtitleColor,
                          height: 1.6,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 36),
                      
                      // Professional Premium Button
                      GestureDetector(
                        onTap: onRetry,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: double.infinity,
                          height: 54,
                          decoration: BoxDecoration(
                            gradient: isDarkMode ? AppColors.darkAccentGradient : AppColors.warmAccentGradient,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: accentColor.withValues(alpha: 0.35),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.refresh_rounded, color: Colors.white, size: 22),
                                SizedBox(width: 10),
                                Text(
                                  "Réessayer",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      
                      if (onBack != null) ...[
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: onBack,
                          style: TextButton.styleFrom(
                            foregroundColor: subtitleColor,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.home_outlined, size: 20),
                              SizedBox(width: 8),
                              Text(
                                "Retour à l'accueil",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
