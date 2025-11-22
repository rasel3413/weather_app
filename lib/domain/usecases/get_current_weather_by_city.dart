import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetCurrentWeatherByCity {
  final WeatherRepository repository;

  GetCurrentWeatherByCity(this.repository);

  Future<WeatherEntity> call(String cityName) async {
    return await repository.getCurrentWeatherByCity(cityName);
  }
}
