class HourlyForecast {
  final String time;
  final double tempC;
  final String iconUrl;
  final int chanceOfRain;

  HourlyForecast({
    required this.time,
    required this.tempC,
    required this.iconUrl,
    required this.chanceOfRain,
  });
}

class WeatherEntity {
  final String cityName;
  final String country;
  final double tempC;
  final double tempF;
  final String condition;
  final String iconUrl;
  final double minTempC;
  final double maxTempC;
  final double windKph;
  final int humidity;
  final double feelsLikeC;
  final int uvIndex;
  final double pressureMb;
  final double visibilityKm;
  final String sunrise;
  final String sunset;
  final int airQuality;
  final List<HourlyForecast> hourlyForecast;

  WeatherEntity({
    required this.cityName,
    required this.country,
    required this.tempC,
    required this.tempF,
    required this.condition,
    required this.iconUrl,
    required this.minTempC,
    required this.maxTempC,
    required this.windKph,
    required this.humidity,
    required this.feelsLikeC,
    required this.uvIndex,
    required this.pressureMb,
    required this.visibilityKm,
    required this.sunrise,
    required this.sunset,
    required this.airQuality,
    required this.hourlyForecast,
  });
}
