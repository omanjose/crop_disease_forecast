import 'package:equatable/equatable.dart';
import '../../models/forecast_model.dart';

abstract class ForecastState extends Equatable {
  const ForecastState();

  @override
  List<Object?> get props => [];
}

class ForecastInitial extends ForecastState {}

class ForecastLoading extends ForecastState {}

class ForecastLoaded extends ForecastState {
  final ForecastModel forecast;
  final List<ForecastModel>? historicalData;

  const ForecastLoaded({
    required this.forecast,
    this.historicalData,
  });

  @override
  List<Object?> get props => [forecast, historicalData];
}

class ForecastError extends ForecastState {
  final String message;

  const ForecastError(this.message);

  @override
  List<Object?> get props => [message];
}