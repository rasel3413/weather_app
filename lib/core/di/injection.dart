import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/domain/repositories/weather_repository.dart';

import '../../data/datasources/remote_weather_datasource.dart';
import '../../data/repositories/weather_repository_impl.dart';
import '../../domain/usecases/get_current_weather.dart';
import '../../domain/usecases/get_current_weather_by_city.dart';
import '../../presentation/controller/weather_controller.dart';

class Injection {
  static void init() {
    Get.lazyPut(() => http.Client());

    Get.lazyPut<RemoteWeatherDataSource>(
      () => RemoteWeatherDataSourceImpl(client: Get.find()),
    );

    Get.lazyPut<WeatherRepository>(
        () => WeatherRepositoryImpl(remoteDataSource: Get.find()));

    Get.lazyPut(() => GetCurrentWeather(Get.find()));
    Get.lazyPut(() => GetCurrentWeatherByCity(Get.find()));

    Get.lazyPut(() => WeatherController(
        getCurrentWeather: Get.find(),
        getCurrentWeatherByCity: Get.find()));
  }
}