import '../models/forecast_model.dart';
import '../services/ml_service.dart';
import '../services/weather_service.dart';

class ForecastRepository {
  final _mlService = MLService();
  final _weatherService = WeatherService();

  Future<ForecastModel> getForecast({
    required String cropType,
    required String location,
  }) async {
    try {
      final weather = await _weatherService.getWeather(location);

      final forecast = await _mlService.predictDiseaseRisk(
        cropType: cropType,
        location: location,
        weather: weather,
      );

      return forecast;
    } catch (e) {
      throw Exception('Failed to get forecast: ${e.toString()}');
    }
  }

  Future<List<ForecastModel>> getHistoricalData({
    required String cropType,
    required int days,
  }) async {
    // Simulate historical data generation
    await Future.delayed(const Duration(seconds: 1));

    final historicalData = <ForecastModel>[];

    // This would typically fetch from a database
    // For now, we'll generate mock historical data

    return historicalData;
  }
}