import 'package:equatable/equatable.dart';

class WeatherModel extends Equatable {
  final String location;
  final double temperature;
  final double humidity;
  final double rainfall;
  final double windSpeed;
  final String condition;
  final DateTime timestamp;
  final List<DailyForecast> forecast;

  const WeatherModel({
    required this.location,
    required this.temperature,
    required this.humidity,
    required this.rainfall,
    required this.windSpeed,
    required this.condition,
    required this.timestamp,
    required this.forecast,
  });

  @override
  List<Object?> get props => [
    location,
    temperature,
    humidity,
    rainfall,
    windSpeed,
    condition,
    timestamp,
    forecast,
  ];
}

class DailyForecast extends Equatable {
  final DateTime date;
  final double maxTemp;
  final double minTemp;
  final double humidity;
  final double rainfall;
  final String condition;

  const DailyForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.humidity,
    required this.rainfall,
    required this.condition,
  });

  @override
  List<Object?> get props => [date, maxTemp, minTemp, humidity, rainfall, condition];
}