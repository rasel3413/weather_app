import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';

import '../../domain/entities/weather_entity.dart';
import '../../domain/usecases/get_current_weather.dart';
import '../../domain/usecases/get_current_weather_by_city.dart';

class WeatherController extends GetxController {
  final GetCurrentWeather getCurrentWeather;
  final GetCurrentWeatherByCity getCurrentWeatherByCity;

  WeatherController(
      {required this.getCurrentWeather,
      required this.getCurrentWeatherByCity});

  var isLoading = true.obs;
  var weather = Rxn<WeatherEntity>();
  var errorMessage = "".obs;

  @override
  void onInit() {
    super.onInit();
    fetchWeatherForCurrentLocation();
  }

  Future<void> fetchWeatherForCurrentLocation() async {
    try {
      isLoading(true);
      errorMessage("");

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        errorMessage("Location services are disabled.");
        isLoading(false);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          errorMessage("Location permission denied");
          isLoading(false);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        errorMessage("Location permissions are permanently denied");
        isLoading(false);
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final result =
          await getCurrentWeather(position.latitude, position.longitude);
      weather.value = result;
    } catch (e) {
      errorMessage("Failed to get weather: ${e.toString()}");
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchWeatherByCity(String cityName) async {
    try {
      isLoading(true);
      errorMessage("");
      final result = await getCurrentWeatherByCity(cityName);
      weather.value = result;
    } catch (e) {
      errorMessage("Failed to get weather for $cityName: ${e.toString()}");
    } finally {
      isLoading(false);
    }
  }
}