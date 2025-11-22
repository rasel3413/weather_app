import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/domain/entities/weather_entity.dart';

import '../controller/weather_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  LinearGradient _getBackgroundGradient(String condition) {
    final hour = DateTime.now().hour;
    final isNight = hour < 6 || hour > 18;

    if (condition.contains("Sunny") || condition.contains("Clear")) {
      if (isNight) {
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
        );
      }
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF4A90E2), Color(0xFF50C9FF)],
      );
    } else if (condition.contains("Rain") || condition.contains("Shower")) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF373B44), Color(0xFF4A4E69)],
      );
    } else if (condition.contains("Cloudy") || condition.contains("Overcast")) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF83A4D4), Color(0xFFB6CBDB)],
      );
    } else if (condition.contains("Snow")) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFE0EAFC), Color(0xFFCFDEF3)],
      );
    } else {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
      );
    }
  }

  String _getAirQualityText(int aqi) {
    switch (aqi) {
      case 1:
        return 'Good';
      case 2:
        return 'Moderate';
      case 3:
        return 'Unhealthy for Sensitive';
      case 4:
        return 'Unhealthy';
      case 5:
        return 'Very Unhealthy';
      case 6:
        return 'Hazardous';
      default:
        return 'Unknown';
    }
  }

  Color _getAirQualityColor(int aqi) {
    switch (aqi) {
      case 1:
        return Colors.green;
      case 2:
        return Colors.yellow;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.red;
      case 5:
        return const Color(0xFF800080);
      case 6:
        return const Color(0xFF7E0023);
      default:
        return Colors.grey;
    }
  }

  String _getUVIndexText(int uv) {
    if (uv <= 2) return 'Low';
    if (uv <= 5) return 'Moderate';
    if (uv <= 7) return 'High';
    if (uv <= 10) return 'Very High';
    return 'Extreme';
  }

  Color _getUVIndexColor(int uv) {
    if (uv <= 2) return Colors.green;
    if (uv <= 5) return Colors.yellow;
    if (uv <= 7) return Colors.orange;
    if (uv <= 10) return Colors.red;
    return const Color(0xFF800080);
  }

  @override
  Widget build(BuildContext context) {
    final WeatherController controller = Get.find();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Obx(() {
          final weather = controller.weather.value;
          return weather != null
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      weather.cityName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      weather.country,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink();
        }),
        actions: [
          IconButton(
            onPressed: () => _showSearchDialog(context, controller),
            icon: const Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: controller.fetchWeatherForCurrentLocation,
            icon: const Icon(Icons.my_location, color: Colors.white),
          ),
        ],
      ),
      body: Obx(() {
        final weather = controller.weather.value;
        final isLoading = controller.isLoading.value;
        final errorMessage = controller.errorMessage.value;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 800),
          decoration: BoxDecoration(
            gradient: isLoading || weather == null
                ? _getBackgroundGradient("default")
                : _getBackgroundGradient(weather.condition),
          ),
          child: isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation(Colors.white),
                  ),
                )
              : errorMessage.isNotEmpty
              ? _buildErrorWidget(controller)
              : _buildWeatherContent(weather!),
        );
      }),
    );
  }

  Widget _buildErrorWidget(WeatherController controller) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.white, size: 80),
            const SizedBox(height: 20),
            Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: controller.fetchWeatherForCurrentLocation,
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.blue,
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              child: const Text(
                "TRY AGAIN",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherContent(WeatherEntity weather) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {
          final controller = Get.find<WeatherController>();
          await controller.fetchWeatherForCurrentLocation();
        },
        color: Colors.white,
        backgroundColor: Colors.blue,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              const SizedBox(height: 20),
              _buildMainWeatherCard(weather),
              const SizedBox(height: 20),
              _buildHourlyForecast(weather),
              const SizedBox(height: 20),
              _buildWeatherDetailsGrid(weather),
              const SizedBox(height: 20),
              _buildSunriseSunsetCard(weather),
              const SizedBox(height: 20),
              if (weather.airQuality > 0) _buildAirQualityCard(weather),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showSearchDialog(
    BuildContext context,
    WeatherController controller,
  ) async {
    final TextEditingController searchController = TextEditingController();
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text("Search City"),
          content: TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: "Enter city name",
              prefixIcon: const Icon(Icons.location_city),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            autofocus: true,
            onSubmitted: (value) {
              if (value.isNotEmpty) {
                controller.fetchWeatherByCity(value);
                Get.back();
              }
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (searchController.text.isNotEmpty) {
                  controller.fetchWeatherByCity(searchController.text);
                  Get.back();
                }
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Search"),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMainWeatherCard(WeatherEntity weather) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Text(
                DateFormat('EEEE, MMM d').format(DateTime.now()),
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    weather.iconUrl,
                    width: 120,
                    height: 120,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.cloud_off,
                      size: 100,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${weather.tempC.round()}°",
                        style: const TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                      Text(
                        weather.condition,
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildMinMaxTemp("↓ ${weather.minTempC.round()}°", "Min"),
                  Container(
                    height: 40,
                    width: 1,
                    color: Colors.white.withOpacity(0.3),
                  ),
                  _buildMinMaxTemp("${weather.tempC.round()}°", "Current"),
                  Container(
                    height: 40,
                    width: 1,
                    color: Colors.white.withOpacity(0.3),
                  ),
                  _buildMinMaxTemp("↑ ${weather.maxTempC.round()}°", "Max"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMinMaxTemp(String temp, String label) {
    return Column(
      children: [
        Text(
          temp,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildHourlyForecast(WeatherEntity weather) {
    if (weather.hourlyForecast.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Text(
            "Hourly Forecast",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: weather.hourlyForecast.length,
            itemBuilder: (context, index) {
              final hourly = weather.hourlyForecast[index];
              final time = DateTime.parse(hourly.time);
              final hour = DateFormat('HH:mm').format(time);

              return Container(
                width: 90,
                margin: const EdgeInsets.only(right: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            hour,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Image.network(
                            hourly.iconUrl,
                            width: 40,
                            height: 40,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.cloud,
                              size: 30,
                              color: Colors.white70,
                            ),
                          ),
                          Text(
                            "${hourly.tempC.round()}°",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (hourly.chanceOfRain > 0)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.water_drop,
                                  size: 12,
                                  color: Colors.lightBlueAccent,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  "${hourly.chanceOfRain}%",
                                  style: const TextStyle(
                                    color: Colors.lightBlueAccent,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildWeatherDetailsGrid(WeatherEntity weather) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Text(
            "Weather Details",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            _buildDetailCard(
              icon: Icons.air,
              title: "Wind Speed",
              value: "${weather.windKph.round()} km/h",
            ),
            _buildDetailCard(
              icon: Icons.water_drop,
              title: "Humidity",
              value: "${weather.humidity}%",
            ),
            _buildDetailCard(
              icon: Icons.thermostat,
              title: "Feels Like",
              value: "${weather.feelsLikeC.round()}°C",
            ),
            _buildDetailCard(
              icon: Icons.visibility,
              title: "Visibility",
              value: "${weather.visibilityKm.round()} km",
            ),
            _buildDetailCard(
              icon: Icons.compress,
              title: "Pressure",
              value: "${weather.pressureMb.round()} mb",
            ),
            _buildDetailCard(
              icon: Icons.wb_sunny,
              title: "UV Index",
              value: "${weather.uvIndex} (${_getUVIndexText(weather.uvIndex)})",
              valueColor: _getUVIndexColor(weather.uvIndex),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String title,
    required String value,
    Color? valueColor,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  color: valueColor ?? Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSunriseSunsetCard(WeatherEntity weather) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: _buildSunInfo(
                  icon: Icons.wb_sunny,
                  label: "Sunrise",
                  time: weather.sunrise,
                ),
              ),
              Container(
                height: 60,
                width: 1,
                color: Colors.white.withOpacity(0.3),
              ),
              Expanded(
                child: _buildSunInfo(
                  icon: Icons.nights_stay,
                  label: "Sunset",
                  time: weather.sunset,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSunInfo({
    required IconData icon,
    required String label,
    required String time,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 32),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildAirQualityCard(WeatherEntity weather) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.air, color: Colors.white, size: 28),
                  const SizedBox(width: 10),
                  const Text(
                    "Air Quality",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: _getAirQualityColor(
                    weather.airQuality,
                  ).withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: _getAirQualityColor(weather.airQuality),
                    width: 2,
                  ),
                ),
                child: Text(
                  _getAirQualityText(weather.airQuality),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
