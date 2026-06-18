# Weather App — Flutter

Application mobile de météo développée avec Flutter dans le cadre d'un projet scolaire.

## Équipe de développement

| Membre | Responsabilités |
|---|---|
| **Cheik Kanteye** | Architecture globale, Logique métier, Services, `LoadingScreen` |
| **Fatima Bal** | UI générale, Thème, Navigation, `WelcomeScreen` |
| **Ababacar Wade** | Widgets réutilisables, Animations, `ResultsScreen`, `DetailScreen` |

---

## Architecture

```
lib/
├── main.dart                          # Point d'entrée (Cheik)
└── app/
    ├── core/
    │   ├── constants/
    │   │   └── app_constants.dart     # Constantes & config API (Cheik)
    │   ├── theme/
    │   │   ├── app_theme.dart         # Thème global (Fatima)
    │   │   └── color_schemes.dart     # Palette de couleurs (Fatima)
    │   └── navigation/
    │       └── app_router.dart        # Routeur basé sur le provider (Cheik)
    ├── data/
    │   ├── models/
    │   │   ├── weather_model.dart     # Modèle météo + prévisions (Cheik)
    │   │   └── city_model.dart        # Modèle ville (Cheik)
    │   └── services/
    │       ├── weather_service.dart   # Appels API OpenWeatherMap (Cheik)
    │       └── location_service.dart  # Géolocalisation V2 (Cheik)
    └── presentation/
        ├── providers/
        │   └── weather_provider.dart  # Gestion d'état global (Cheik)
        ├── screens/
        │   ├── welcome_screen.dart    # Accueil & recherche (Fatima)
        │   ├── loading_screen.dart    # Écran de chargement animé (Cheik)
        │   ├── results_screen.dart    # Résultats météo (Ababacar)
        │   └── detail_screen.dart     # Détails météo (Ababacar)
        └── widgets/
            ├── global/
            │   └── glass_card.dart           # Carte glassmorphism (Ababacar)
            ├── results/
            │   └── city_card.dart            # Carte ville (Ababacar)
            └── detail/
                ├── hourly_forecast_strip.dart # Prévisions horaires (Ababacar)
                └── stats_grid.dart            # Grille de statistiques (Ababacar)
```

## Flux de navigation

```
WelcomeScreen → (recherche) → LoadingScreen → (données) → ResultsScreen → (sélection) → DetailScreen
```

La navigation est gérée par `WeatherProvider` via un enum `AppScreen` et le widget `AppRouter`.

## Configuration

### Clé API OpenWeatherMap

1. Créez un compte sur [openweathermap.org](https://openweathermap.org)
2. Générez une clé API gratuite
3. Remplacez `VOTRE_CLE_API_ICI` dans [lib/app/core/constants/app_constants.dart](lib/app/core/constants/app_constants.dart)

```dart
static const String apiKey = 'VOTRE_CLE_API_ICI';
```

## Installation & Lancement

```bash
# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

## Dépendances

| Package | Version | Usage |
|---|---|---|
| `provider` | ^6.1.2 | Gestion d'état |
| `http` | ^1.2.1 | Appels API REST |

## État d'avancement

- [x] Architecture globale & services (Cheik)
- [x] Thème & WelcomeScreen (Fatima)
- [x] ResultsScreen, DetailScreen & Widgets (Ababacar)
