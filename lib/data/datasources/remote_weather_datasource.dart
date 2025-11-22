import 'dart:convert';

import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

abstract class RemoteWeatherDataSource {
  Future<WeatherModel> getCurrentWeather(double lat, double lon);
  Future<WeatherModel> getCurrentWeatherByCity(String cityName);
}

class RemoteWeatherDataSourceImpl implements RemoteWeatherDataSource {
  final http.Client client;

  RemoteWeatherDataSourceImpl({required this.client});

  static const String apiKey = "779b0a9ead3a4d2d91875133231210";
  static const String baseUrl = "https://api.weatherapi.com/v1";

  @override
  Future<WeatherModel> getCurrentWeather(double lat, double lon) async {
    final url =
        "$baseUrl/forecast.json?key=$apiKey&q=$lat,$lon&days=1&aqi=yes&alerts=no";

    final response = await client.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to load weather");
    }
  }

  @override
  Future<WeatherModel> getCurrentWeatherByCity(String cityName) async {
    final url =
        "$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1&aqi=yes&alerts=no";

    final response = await client.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to load weather for $cityName");
    }
  }
}
