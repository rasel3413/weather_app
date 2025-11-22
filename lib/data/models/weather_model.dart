import '../../domain/entities/weather_entity.dart';

class HourlyForecastModel extends HourlyForecast {
  HourlyForecastModel({
    required super.time,
    required super.tempC,
    required super.iconUrl,
    required super.chanceOfRain,
  });

  factory HourlyForecastModel.fromJson(Map<String, dynamic> json) {
    return HourlyForecastModel(
      time: json['time'],
      tempC: json['temp_c'].toDouble(),
      iconUrl: "https:${json['condition']['icon']}",
      chanceOfRain: json['chance_of_rain'] ?? 0,
    );
  }
}

class WeatherModel extends WeatherEntity {
  WeatherModel({
    required super.cityName,
    required super.country,
    required super.tempC,
    required super.tempF,
    required super.condition,
    required super.iconUrl,
    required super.minTempC,
    required super.maxTempC,
    required super.windKph,
    required super.humidity,
    required super.feelsLikeC,
    required super.uvIndex,
    required super.pressureMb,
    required super.visibilityKm,
    required super.sunrise,
    required super.sunset,
    required super.airQuality,
    required super.hourlyForecast,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final location = json['location'];
    final current = json['current'];
    final forecastDay = json['forecast']['forecastday'][0];
    final day = forecastDay['day'];
    final astro = forecastDay['astro'];
    final hourlyData = forecastDay['hour'] as List;

    // Get next 6 hours starting from current hour
    final now = DateTime.now();
    final currentHour = now.hour;
    final hourlyForecast = hourlyData
        .where((hour) {
          final hourTime = DateTime.parse(hour['time']);
          return hourTime.isAfter(now) || hourTime.hour == currentHour;
        })
        .take(6)
        .map((hour) => HourlyForecastModel.fromJson(hour))
        .toList();

    return WeatherModel(
      cityName: location['name'],
      country: location['country'],
      tempC: current['temp_c'].toDouble(),
      tempF: current['temp_f'].toDouble(),
      condition: current['condition']['text'],
      iconUrl: "https:${current['condition']['icon']}",
      minTempC: day['mintemp_c'].toDouble(),
      maxTempC: day['maxtemp_c'].toDouble(),
      windKph: current['wind_kph'].toDouble(),
      humidity: current['humidity'],
      feelsLikeC: current['feelslike_c'].toDouble(),
      uvIndex: current['uv']?.toInt() ?? 0,
      pressureMb: current['pressure_mb']?.toDouble() ?? 0.0,
      visibilityKm: current['vis_km']?.toDouble() ?? 0.0,
      sunrise: astro['sunrise'] ?? '',
      sunset: astro['sunset'] ?? '',
      airQuality: current['air_quality']?['us-epa-index'] ?? 0,
      hourlyForecast: hourlyForecast,
    );
  }
}
