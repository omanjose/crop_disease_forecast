import 'package:equatable/equatable.dart';

abstract class ForecastEvent extends Equatable {
  const ForecastEvent();

  @override
  List<Object?> get props => [];
}

class LoadForecast extends ForecastEvent {
  final String cropType;
  final String location;

  const LoadForecast({
    required this.cropType,
    required this.location,
  });

  @override
  List<Object?> get props => [cropType, location];
}

class RefreshForecast extends ForecastEvent {}

class LoadHistoricalData extends ForecastEvent {
  final String cropType;
  final int days;

  const LoadHistoricalData({
    required this.cropType,
    required this.days,
  });

  @override
  List<Object?> get props => [cropType, days];
}