// TODO (V2 - Cheikh Kanteye) : Implémenter la géolocalisation de l'utilisateur.
// Ajouter les packages : geolocator, geocoding
// Ajouter les permissions dans AndroidManifest.xml et Info.plist

class LocationService {
  /// Retourne le nom de la ville de l'utilisateur selon sa position GPS.
  /// Lève une [LocationException] si les permissions sont refusées
  /// ou si la géolocalisation échoue.
  Future<String> getCurrentCityName() async {
    throw const LocationException(
      'Géolocalisation non encore implémentée (V2).',
    );
  }
}

class LocationException implements Exception {
  final String message;
  const LocationException(this.message);

  @override
  String toString() => message;
}
