import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherRepository {
  final _weatherService = WeatherService();

  Future<WeatherModel> getWeather(String location) async {
    try {
      return await _weatherService.getWeather(location);
    } catch (e) {
      throw Exception('Failed to get weather: ${e.toString()}');
    }
  }
}