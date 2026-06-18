import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Palette bleue principale 
  static const Color navyDeep     = Color(0xFF060D1F); // fond le plus sombre
  static const Color navyDark     = Color(0xFF0D1628); // surface sombre
  static const Color navyMedium   = Color(0xFF192540); // card sombre
  static const Color navyBorder   = Color(0xFF263650); // bordures sombres
  static const Color navyMuted    = Color(0xFF3A5070); // hints sombres

  // Accents bleus 
  static const Color blueAccent   = Color(0xFF4A8FE8); // accent principal
  static const Color blueBright   = Color(0xFF7AB4FF); // accent secondaire / or
  static const Color blueDeep     = Color(0xFF2260C4); // bleu profond pour gradient

  // Accents chauds (light theme accent)  
  static const Color warmOrange     = Color(0xFFE8956D);
  static const Color warmGold       = Color(0xFFF0A060);
  static const Color warmOrangeDeep = Color(0xFFD4713A);

  // Backgrounds neutres  
  static const Color warmBeige      = Color(0xFFDEE6F2);
  static const Color warmBeigeDark  = Color(0xFFCAD8EC);
  static const Color warmBrown      = Color(0xFF1A3A6C);
  static const Color warmBrownLight = Color(0xFF3A5A90);

  // Thème CLAIR
  static const Color lightBackground    = Color(0xFFE9EAF1); // bleu-gris doux
  static const Color lightSurface       = Color(0xFFF2F5FC); // blanc cassé légèrement bleuté
  static const Color lightSurfaceCard   = Color(0xFFE8EDF8); // card légèrement contrastée
  static const Color lightBorder        = Color(0xFFBBCCE8);
  static const Color lightTextPrimary   = Color(0xFF081428);
  static const Color lightTextSecondary = Color(0xFF3A5080);
  static const Color lightTextHint      = Color(0xFF6A88B8);
  static const Color lightBadgeBg       = Color(0xFFDCEAFF);
  static const Color lightBadgeText     = Color(0xFF163060);

  // Thème SOMBRE 
  static const Color darkBackground    = Color(0xFF060D1F);
  static const Color darkSurface       = Color(0xFF0D1628);
  static const Color darkSurfaceCard   = Color(0xFF192540);
  static const Color darkBorder        = Color(0xFF263650);
  static const Color darkTextPrimary   = Color(0xFFE4EEFF);
  static const Color darkTextSecondary = Color(0xFF8AAAD0);
  static const Color darkTextHint      = Color(0xFF4A6090);
  static const Color darkBadgeBg       = Color(0xFF192540);
  static const Color darkBadgeText     = Color(0xFFB4CCEE);

  // Gradients 
  static const LinearGradient lightBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFDEE6F2), Color(0xFFD2DCF0), Color(0xFFC8D4EC)],
  );

  static const LinearGradient darkBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF060D1F), Color(0xFF0A1428), Color(0xFF0F1C38)],
  );

  static const LinearGradient cardOverlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0x99000000)],
  );

  /// Gradient chaud — accent light theme
  static const LinearGradient warmAccentGradient = LinearGradient(
    colors: [warmOrangeDeep, warmOrange],
  );

  /// Gradient bleu — accent dark theme
  static const LinearGradient darkAccentGradient = LinearGradient(
    colors: [blueDeep, blueAccent],
  );

  // Ombres
  static List<BoxShadow> cardShadowLight = [
    BoxShadow(
      color: const Color(0xFF1A3A6C).withOpacity(0.10),
      blurRadius: 20,
      spreadRadius: 0,
      offset: const Offset(0, 6),
    ),
    BoxShadow(
      color: const Color(0xFF1A3A6C).withOpacity(0.05),
      blurRadius: 8,
      spreadRadius: 0,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> cardShadowDark = [
    BoxShadow(
      color: Colors.black.withOpacity(0.5),
      blurRadius: 20,
      spreadRadius: 0,
      offset: const Offset(0, 6),
    ),
  ];
}

class AppColorSchemes {
  AppColorSchemes._();

  static const ColorScheme light = ColorScheme(
    brightness: Brightness.light,
    primary:              AppColors.warmBrown,
    onPrimary:            Colors.white,
    primaryContainer:     AppColors.warmBeigeDark,
    onPrimaryContainer:   AppColors.warmBrown,
    secondary:            AppColors.warmOrange,
    onSecondary:          Colors.white,
    secondaryContainer:   Color(0xFFFFE8D8),
    onSecondaryContainer: AppColors.warmBrown,
    tertiary:             AppColors.warmGold,
    onTertiary:           Colors.white,
    error:                Color(0xFFBA1A1A),
    onError:              Colors.white,
    errorContainer:       Color(0xFFFFDAD6),
    onErrorContainer:     Color(0xFF410002),
    surface:              AppColors.lightSurface,
    onSurface:            AppColors.lightTextPrimary,
    surfaceContainerHighest: AppColors.lightSurfaceCard,
    onSurfaceVariant:     AppColors.lightTextSecondary,
    outline:              AppColors.lightBorder,
    outlineVariant:       Color(0xFFD8E6FF),
    shadow:               Color(0x1A1A3A6C),
    scrim:                Colors.black26,
    inverseSurface:       AppColors.darkSurface,
    onInverseSurface:     AppColors.darkTextPrimary,
    inversePrimary:       AppColors.warmBeige,
  );

  static const ColorScheme dark = ColorScheme(
    brightness: Brightness.dark,
    primary:              AppColors.blueBright,
    onPrimary:            AppColors.darkBackground,
    primaryContainer:     AppColors.darkSurfaceCard,
    onPrimaryContainer:   AppColors.blueBright,
    secondary:            AppColors.blueAccent,
    onSecondary:          AppColors.darkBackground,
    secondaryContainer:   Color(0xFF152040),
    onSecondaryContainer: AppColors.blueAccent,
    tertiary:             AppColors.warmBeige,
    onTertiary:           AppColors.darkBackground,
    error:                Color(0xFFFFB4AB),
    onError:              Color(0xFF690005),
    errorContainer:       Color(0xFF93000A),
    onErrorContainer:     Color(0xFFFFDAD6),
    surface:              AppColors.darkSurface,
    onSurface:            AppColors.darkTextPrimary,
    surfaceContainerHighest: AppColors.darkSurfaceCard,
    onSurfaceVariant:     AppColors.darkTextSecondary,
    outline:              AppColors.darkBorder,
    outlineVariant:       Color(0xFF1E3050),
    shadow:               Colors.black,
    scrim:                Colors.black54,
    inverseSurface:       AppColors.lightSurface,
    onInverseSurface:     AppColors.lightTextPrimary,
    inversePrimary:       AppColors.warmBrown,
  );
}
