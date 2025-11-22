import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/remote_weather_datasource.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final RemoteWeatherDataSource remoteDataSource;

  WeatherRepositoryImpl({required this.remoteDataSource});

  @override
  Future<WeatherEntity> getCurrentWeather(double lat, double lon) async {
    try {
      return await remoteDataSource.getCurrentWeather(lat, lon);
    } catch (e) {
      throw Exception("No internet or location error");
    }
  }

  @override
  Future<WeatherEntity> getCurrentWeatherByCity(String cityName) async {
    try {
      return await remoteDataSource.getCurrentWeatherByCity(cityName);
    } catch (e) {
      throw Exception("Failed to get weather for $cityName");
    }
  }
}