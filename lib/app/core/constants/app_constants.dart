class AppConstants {
  // OpenWeatherMap API
  // Remplacez cette valeur par votre clé API OpenWeatherMap
  static const String apiKey = 'fcad551506775c18be8e2b5ae61bc3d3';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String iconBaseUrl = 'https://openweathermap.org/img/wn';

  // Routes
  static const String routeWelcome = '/';
  static const String routeLoading = '/loading';
  static const String routeResults = '/results';
  static const String routeDetail = '/detail';

  // Durées d'animation
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration loadingTimeout = Duration(seconds: 15);
}
