import 'dart:math';
import '../models/weather_model.dart';

class WeatherService {
  final _random = Random();

  /// Simulates weather API call with realistic Nigerian weather patterns
  Future<WeatherModel> getWeather(String location) async {
    await Future.delayed(const Duration(seconds: 1));

    // Simulate Nigerian weather patterns (tropical climate)
    final temperature = _generateTemperature();
    final humidity = _generateHumidity();
    final rainfall = _generateRainfall();
    final windSpeed = _generateWindSpeed();
    final condition = _determineCondition(rainfall, humidity);

    // Generate 7-day forecast
    final forecast = _generate7DayForecast();

    return WeatherModel(
      location: location,
      temperature: temperature,
      humidity: humidity,
      rainfall: rainfall,
      windSpeed: windSpeed,
      condition: condition,
      timestamp: DateTime.now(),
      forecast: forecast,
    );
  }

  double _generateTemperature() {
    // Nigeria: typically 25-35°C
    return 25 + _random.nextDouble() * 10;
  }

  double _generateHumidity() {
    // Nigeria: typically 60-90% humidity
    return 60 + _random.nextDouble() * 30;
  }

  double _generateRainfall() {
    // Rainfall varies by season: 0-80mm daily
    final isRainySeason = DateTime.now().month >= 4 && DateTime.now().month <= 10;
    if (isRainySeason) {
      return _random.nextDouble() * 60;
    } else {
      return _random.nextDouble() * 10;
    }
  }

  double _generateWindSpeed() {
    // Wind speed: 5-20 km/h
    return 5 + _random.nextDouble() * 15;
  }

  String _determineCondition(double rainfall, double humidity) {
    if (rainfall > 30) return 'Heavy Rain';
    if (rainfall > 10) return 'Rainy';
    if (humidity > 80) return 'Cloudy';
    if (humidity > 60) return 'Partly Cloudy';
    return 'Sunny';
  }

  List<DailyForecast> _generate7DayForecast() {
    final forecasts = <DailyForecast>[];

    for (int i = 1; i <= 7; i++) {
      final date = DateTime.now().add(Duration(days: i));
      final maxTemp = 27 + _random.nextDouble() * 8;
      final minTemp = maxTemp - (5 + _random.nextDouble() * 3);
      final humidity = 60 + _random.nextDouble() * 30;
      final rainfall = _random.nextDouble() * 40;
      final condition = _determineCondition(rainfall, humidity);

      forecasts.add(DailyForecast(
        date: date,
        maxTemp: maxTemp,
        minTemp: minTemp,
        humidity: humidity,
        rainfall: rainfall,
        condition: condition,
      ));
    }

    return forecasts;
  }
}