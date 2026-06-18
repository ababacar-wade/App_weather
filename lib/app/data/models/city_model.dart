class CityModel {
  final String name;
  final String country;
  final String? state;
  final double lat;
  final double lon;
  final String imagePath;

  const CityModel({
    required this.name,
    required this.country,
    this.state,
    required this.lat,
    required this.lon,
    required this.imagePath,
  });

  factory CityModel.fromJson(Map<String, dynamic> json, String imagePath) {
    return CityModel(
      name: json['name'] as String,
      country: json['sys']['country'] as String,
      lat: (json['coord']['lat'] as num).toDouble(),
      lon: (json['coord']['lon'] as num).toDouble(),
      imagePath: imagePath,
    );
  }


  String get displayName =>
      state != null ? '$name, $state, $country' : '$name, $country';
}
