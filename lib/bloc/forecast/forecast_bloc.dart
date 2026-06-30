import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'forecast_event.dart';
import 'forecast_state.dart';
import '../../repositories/forecast_repository.dart';

class ForecastBloc extends Bloc<ForecastEvent, ForecastState> {
  final ForecastRepository forecastRepository;
  final logger = Logger();

  ForecastBloc({required this.forecastRepository}) : super(ForecastInitial()) {
    on<LoadForecast>(_onLoadForecast);
    on<RefreshForecast>(_onRefreshForecast);
    on<LoadHistoricalData>(_onLoadHistoricalData);
  }

  Future<void> _onLoadForecast(
      LoadForecast event,
      Emitter<ForecastState> emit,
      ) async {
    emit(ForecastLoading());

    try {
      final forecast = await forecastRepository.getForecast(
        cropType: event.cropType,
        location: event.location,
      );

      emit(ForecastLoaded(forecast: forecast));
    } catch (e) {
      logger.e('Forecast load error: $e');
      emit(ForecastError(e.toString()));
    }
  }

  Future<void> _onRefreshForecast(
      RefreshForecast event,
      Emitter<ForecastState> emit,
      ) async {
    if (state is ForecastLoaded) {
      final currentState = state as ForecastLoaded;

      try {
        final forecast = await forecastRepository.getForecast(
          cropType: currentState.forecast.cropType,
          location: currentState.forecast.location,
        );

        emit(ForecastLoaded(
          forecast: forecast,
          historicalData: currentState.historicalData,
        ));
      } catch (e) {
        logger.e('Forecast refresh error: $e');
      }
    }
  }

  Future<void> _onLoadHistoricalData(
      LoadHistoricalData event,
      Emitter<ForecastState> emit,
      ) async {
    if (state is ForecastLoaded) {
      final currentState = state as ForecastLoaded;

      try {
        final historicalData = await forecastRepository.getHistoricalData(
          cropType: event.cropType,
          days: event.days,
        );

        emit(ForecastLoaded(
          forecast: currentState.forecast,
          historicalData: historicalData,
        ));
      } catch (e) {
        logger.e('Historical data load error: $e');
      }
    }
  }
}