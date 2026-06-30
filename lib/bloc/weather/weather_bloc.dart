import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'weather_event.dart';
import 'weather_state.dart';
import '../../repositories/weather_repository.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherRepository weatherRepository;
  final logger = Logger();

  WeatherBloc({required this.weatherRepository}) : super(WeatherInitial()) {
    on<LoadWeather>(_onLoadWeather);
    on<RefreshWeather>(_onRefreshWeather);
  }

  Future<void> _onLoadWeather(
      LoadWeather event,
      Emitter<WeatherState> emit,
      ) async {
    emit(WeatherLoading());

    try {
      final weather = await weatherRepository.getWeather(event.location);
      emit(WeatherLoaded(weather));
    } catch (e) {
      logger.e('Weather load error: $e');
      emit(WeatherError(e.toString()));
    }
  }

  Future<void> _onRefreshWeather(
      RefreshWeather event,
      Emitter<WeatherState> emit,
      ) async {
    if (state is WeatherLoaded) {
      final currentState = state as WeatherLoaded;

      try {
        final weather = await weatherRepository.getWeather(
          currentState.weather.location,
        );
        emit(WeatherLoaded(weather));
      } catch (e) {
        logger.e('Weather refresh error: $e');
      }
    }
  }
}