import 'package:flutter/foundation.dart';
import '../../data/data_sources/city_data.dart';
import '../../data/models/weather_model.dart';
import '../../data/services/weather_service.dart';

enum AppScreen { welcome, loading, results, detail, error }

class WeatherProvider extends ChangeNotifier {
  final WeatherService _weatherService;

  WeatherProvider({WeatherService? weatherService})
      : _weatherService = weatherService ?? WeatherService();

  // --- État ---
  AppScreen _currentScreen = AppScreen.welcome;
  WeatherModel? _currentWeather;
  List<Map<String, dynamic>> _citiesWeather = [];
  String? _errorMessage;
  String _searchQuery = '';

  // --- Getters ---
  AppScreen get currentScreen => _currentScreen;
  WeatherModel? get currentWeather => _currentWeather;
  List<Map<String, dynamic>> get citiesWeather => _citiesWeather;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  bool get hasError => _errorMessage != null;

  /// Lance la recherche météo pour [city].
  /// Navigue vers LoadingScreen, récupère les données,
  /// puis vers ResultsScreen ou affiche l'erreur.
  Future<void> searchWeather(String city) async {
    if (city.trim().isEmpty) return;

    _searchQuery = city.trim();
    _errorMessage = null;
    _currentScreen = AppScreen.loading;
    notifyListeners();

    try {
      final results = await Future.wait([
        _weatherService.fetchFullWeather(_searchQuery),
        Future.delayed(const Duration(milliseconds: 7000)),
      ]);
      _currentWeather = results[0] as WeatherModel;
      _currentScreen = AppScreen.results;
    } on WeatherException catch (e) {
      _errorMessage = e.message;
      _currentScreen = AppScreen.error;
    } catch (e) {
      _errorMessage = 'Une erreur inattendue est survenue. Réessayez.';
      _currentScreen = AppScreen.error;
    }

    notifyListeners();
  }

  /// Fetch la météo des 5 villes de [CityData.cities] pendant le LoadingScreen.
  Future<void> fetchCitiesWeather() async {
    _errorMessage = null;
    _citiesWeather = [];
    _searchQuery = 'Météo Sénégal';
    _currentScreen = AppScreen.loading;
    notifyListeners();

    try {
      final weatherFutures = CityData.cities
          .map((c) => _weatherService.fetchWeather(c.lat, c.lon))
          .toList();

      final results = await Future.wait([
        Future.wait(weatherFutures),
        Future.delayed(const Duration(milliseconds: 7000)),
      ]);

      _citiesWeather = List<Map<String, dynamic>>.from(results[0] as List);
      _currentScreen = AppScreen.results;
    } on WeatherException catch (e) {
      _errorMessage = e.message;
      _currentScreen = AppScreen.error;
    } catch (e) {
      _errorMessage = 'Une erreur inattendue est survenue. Réessayez.';
      _currentScreen = AppScreen.error;
    }

    notifyListeners();
  }

  /// Navigue vers le DetailScreen avec la météo déjà chargée.
  void showDetail() {
    if (_currentWeather == null) return;
    _currentScreen = AppScreen.detail;
    notifyListeners();
  }

  /// Retourne à l'écran de résultats.
  void goToResults() {
    _currentScreen = AppScreen.results;
    notifyListeners();
  }

  /// Simule le LoadingScreen pendant [duration] puis navigue vers ResultsScreen.
  Future<void> simulateLoading([Duration duration = const Duration(seconds: 8)]) async {
    _searchQuery = 'Simulation...';
    _currentScreen = AppScreen.loading;
    notifyListeners();

    await Future.delayed(duration);

    _searchQuery = '';
    _currentScreen = AppScreen.results;
    notifyListeners();
  }

  /// Tente de rejouer la dernière action (souvent explore ou search).
  void retry() {
    if (_searchQuery.isNotEmpty && _searchQuery != 'Météo Sénégal') {
      searchWeather(_searchQuery);
    } else {
      fetchCitiesWeather();
    }
  }

  /// Retourne à l'écran d'accueil et réinitialise l'état.
  void goToWelcome() {
    _currentWeather = null;
    _citiesWeather = [];
    _errorMessage = null;
    _searchQuery = '';
    _currentScreen = AppScreen.welcome;
    notifyListeners();
  }

  @override
  void dispose() {
    _weatherService.dispose();
    super.dispose();
  }
}
