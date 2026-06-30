import 'package:equatable/equatable.dart';

abstract class WeatherEvent extends Equatable {
  const WeatherEvent();

  @override
  List<Object?> get props => [];
}

class LoadWeather extends WeatherEvent {
  final String location;

  const LoadWeather(this.location);

  @override
  List<Object?> get props => [location];
}

class RefreshWeather extends WeatherEvent {}