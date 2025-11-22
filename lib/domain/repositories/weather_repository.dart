import '../entities/weather_entity.dart';

abstract class WeatherRepository {
  Future<WeatherEntity> getCurrentWeather(double lat, double lon);
  Future<WeatherEntity> getCurrentWeatherByCity(String cityName);
}