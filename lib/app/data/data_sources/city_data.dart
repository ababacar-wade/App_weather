import 'package:weather_app/app/core/constants/image_constants.dart';
import 'package:weather_app/app/data/models/city_model.dart';

class CityData {
  static List<CityModel> cities = [
    CityModel(
      name: "Dakar",
      country: "Senegal",
      lat: 14.7167,
      lon: -17.4677,
      imagePath: ImageConstants.dkImg,
    ),
    CityModel(
      name: "Gorée",
      country: "Senegal",
      lat: 14.6667,
      lon: -17.4000,
      imagePath: ImageConstants.goreeImg,
    ),
    CityModel(
      name: "Thiès",
      country: "Senegal",
      lat: 14.7886,
      lon: -16.9256,
      imagePath: ImageConstants.thiesImg,
    ),
    CityModel(
      name: "Saint-Louis",
      country: "Senegal",
      lat: 16.0333,
      lon: -16.5000,
      imagePath: ImageConstants.saintLouisImg,
    ),
    CityModel(
      name: "Touba",
      country: "Senegal",
      lat: 14.8667,
      lon: -15.8833,
      imagePath: ImageConstants.toubaImg,
    ),
  ];
}
