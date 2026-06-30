import 'dart:math';
import '../models/forecast_model.dart';
import '../models/disease_model.dart';
import '../models/weather_model.dart';
import '../utils/nigeria_crops_data.dart';


class MLService {
  final _random = Random();

  /// Advanced ML prediction algorithm simulating real disease risk forecasting
  Future<ForecastModel> predictDiseaseRisk({
    required String cropType,
    required String location,
    required WeatherModel weather,
  }) async {
    // Simulate ML processing time
    await Future.delayed(const Duration(seconds: 2));

    final cropData = NigeriaCropsData.getCropByName(cropType);
    if (cropData == null) {
      throw Exception('Crop type not found');
    }

    // Calculate environmental risk factors
    final tempRisk = _calculateTemperatureRisk(weather.temperature, cropType);
    final humidityRisk = _calculateHumidityRisk(weather.humidity);
    final rainfallRisk = _calculateRainfallRisk(weather.rainfall);

    // Generate disease predictions with realistic algorithms
    final diseases = _predictDiseases(
      cropData.commonDiseases,
      tempRisk,
      humidityRisk,
      rainfallRisk,
    );

    // Calculate overall risk score (weighted average)
    final overallRisk = _calculateOverallRisk(diseases, tempRisk, humidityRisk, rainfallRisk);

    // Generate risk trend (past 7 days simulation)
    final riskTrend = _generateRiskTrend(overallRisk);

    // Generate AI-powered recommendations
    final recommendations = _generateRecommendations(
      cropType,
      overallRisk,
      weather,
      diseases,
    );

    return ForecastModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      cropType: cropType,
      location: location,
      timestamp: DateTime.now(),
      overallRiskScore: overallRisk,
      diseases: diseases,
      environmentalFactors: {
        'temperature': weather.temperature,
        'humidity': weather.humidity,
        'rainfall': weather.rainfall,
        'windSpeed': weather.windSpeed,
        'temperatureRisk': tempRisk,
        'humidityRisk': humidityRisk,
        'rainfallRisk': rainfallRisk,
      },
      recommendations: recommendations,
      riskTrend: riskTrend,
    );
  }

  double _calculateTemperatureRisk(double temp, String cropType) {
    // Optimal temperature ranges for Nigerian crops
    final optimalRanges = {
      'Maize': [20, 30],
      'Rice': [25, 35],
      'Cassava': [25, 29],
      'Yam': [25, 30],
      'Cowpea': [20, 30],
      'Sorghum': [25, 30],
      'Millet': [26, 32],
      'Groundnut': [22, 30],
    };

    final range = optimalRanges[cropType] ?? [20, 30];
    final optimalMin = range[0].toDouble();
    final optimalMax = range[1].toDouble();

    if (temp >= optimalMin && temp <= optimalMax) {
      return 0.1 + _random.nextDouble() * 0.1; // Low risk
    } else if (temp < optimalMin - 5 || temp > optimalMax + 5) {
      return 0.7 + _random.nextDouble() * 0.3; // High risk
    } else {
      return 0.4 + _random.nextDouble() * 0.2; // Moderate risk
    }
  }

  double _calculateHumidityRisk(double humidity) {
    // High humidity promotes fungal diseases
    if (humidity > 80) {
      return 0.7 + _random.nextDouble() * 0.3;
    } else if (humidity > 60) {
      return 0.4 + _random.nextDouble() * 0.2;
    } else {
      return 0.1 + _random.nextDouble() * 0.2;
    }
  }

  double _calculateRainfallRisk(double rainfall) {
    // Excessive rainfall increases disease risk
    if (rainfall > 50) {
      return 0.6 + _random.nextDouble() * 0.3;
    } else if (rainfall > 20) {
      return 0.3 + _random.nextDouble() * 0.2;
    } else {
      return 0.1 + _random.nextDouble() * 0.1;
    }
  }

  List<DiseaseModel> _predictDiseases(
      List<String> commonDiseases,
      double tempRisk,
      double humidityRisk,
      double rainfallRisk,
      ) {
    return commonDiseases.map((diseaseName) {
      // Each disease has different sensitivity to environmental factors
      final diseaseRisk = _calculateDiseaseSpecificRisk(
        diseaseName,
        tempRisk,
        humidityRisk,
        rainfallRisk,
      );

      return DiseaseModel(
        id: diseaseName.toLowerCase().replaceAll(' ', '_'),
        name: diseaseName,
        description: _getDiseaseDescription(diseaseName),
        riskLevel: diseaseRisk,
        symptoms: _getDiseaseSymptoms(diseaseName),
        preventionMeasures: _getPreventionMeasures(diseaseName),
        severity: _getSeverityLevel(diseaseRisk),
      );
    }).toList();
  }

  double _calculateDiseaseSpecificRisk(
      String disease,
      double tempRisk,
      double humidityRisk,
      double rainfallRisk,
      ) {
    // Different diseases have different environmental sensitivities
    final weights = _getDiseaseWeights(disease);

    final weightedRisk = (tempRisk * weights['temp']!) +
        (humidityRisk * weights['humidity']!) +
        (rainfallRisk * weights['rainfall']!);

    // Add some randomness to simulate real-world variability
    final noise = (_random.nextDouble() - 0.5) * 0.1;

    return (weightedRisk + noise).clamp(0.0, 1.0);
  }

  Map<String, double> _getDiseaseWeights(String disease) {
    // Realistic disease sensitivity patterns
    final weightMap = {
      'Leaf Blight': {'temp': 0.3, 'humidity': 0.5, 'rainfall': 0.2},
      'Stem Rot': {'temp': 0.2, 'humidity': 0.6, 'rainfall': 0.2},
      'Mosaic Virus': {'temp': 0.4, 'humidity': 0.3, 'rainfall': 0.3},
      'Bacterial Wilt': {'temp': 0.4, 'humidity': 0.4, 'rainfall': 0.2},
      'Root Rot': {'temp': 0.2, 'humidity': 0.4, 'rainfall': 0.4},
      'Blast Disease': {'temp': 0.3, 'humidity': 0.5, 'rainfall': 0.2},
      'Brown Spot': {'temp': 0.3, 'humidity': 0.4, 'rainfall': 0.3},
      'Sheath Blight': {'temp': 0.3, 'humidity': 0.5, 'rainfall': 0.2},
      'Anthracnose': {'temp': 0.3, 'humidity': 0.4, 'rainfall': 0.3},
      'Downy Mildew': {'temp': 0.2, 'humidity': 0.6, 'rainfall': 0.2},
      'Rust Disease': {'temp': 0.4, 'humidity': 0.4, 'rainfall': 0.2},
      'Leaf Spot': {'temp': 0.3, 'humidity': 0.4, 'rainfall': 0.3},
      'Smut': {'temp': 0.4, 'humidity': 0.3, 'rainfall': 0.3},
    };

    return weightMap[disease] ?? {'temp': 0.33, 'humidity': 0.33, 'rainfall': 0.34};
  }

  double _calculateOverallRisk(
      List<DiseaseModel> diseases,
      double tempRisk,
      double humidityRisk,
      double rainfallRisk,
      ) {
    if (diseases.isEmpty) return 0.2;

    // Weighted average of disease risks
    final avgDiseaseRisk = diseases.map((d) => d.riskLevel).reduce((a, b) => a + b) / diseases.length;

    // Combine with environmental factors
    final environmentalRisk = (tempRisk + humidityRisk + rainfallRisk) / 3;

    // 70% disease risk, 30% environmental
    return (avgDiseaseRisk * 0.7 + environmentalRisk * 0.3).clamp(0.0, 1.0);
  }

  Map<String, double> _generateRiskTrend(double currentRisk) {
    final trend = <String, double>{};
    final now = DateTime.now();

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dateKey = '${date.month}/${date.day}';

      // Simulate historical trend with realistic variation
      final variation = (_random.nextDouble() - 0.5) * 0.2;
      final historicalRisk = (currentRisk + variation).clamp(0.0, 1.0);
      trend[dateKey] = historicalRisk;
    }

    return trend;
  }

  List<String> _generateRecommendations(
      String cropType,
      double overallRisk,
      WeatherModel weather,
      List<DiseaseModel> diseases,
      ) {
    final recommendations = <String>[];

    // Risk-based recommendations
    if (overallRisk > 0.7) {
      recommendations.add('🚨 URGENT: Immediate action required. Disease outbreak highly likely.');
      recommendations.add('Apply preventive fungicides or bactericides as appropriate.');
      recommendations.add('Increase field monitoring frequency to twice daily.');
    } else if (overallRisk > 0.5) {
      recommendations.add('⚠️ WARNING: Elevated disease risk detected.');
      recommendations.add('Prepare preventive treatments and monitor closely.');
    } else if (overallRisk > 0.3) {
      recommendations.add('✓ Moderate risk. Maintain regular monitoring schedule.');
    } else {
      recommendations.add('✓ Low risk. Continue normal crop management practices.');
    }

    // Weather-based recommendations
    if (weather.humidity > 80) {
      recommendations.add('High humidity detected. Improve air circulation around plants.');
    }

    if (weather.rainfall > 30) {
      recommendations.add('Heavy rainfall recorded. Check for waterlogging and improve drainage.');
    }

    if (weather.temperature > 35) {
      recommendations.add('High temperatures may stress plants. Consider irrigation scheduling.');
    }

    // Disease-specific recommendations
    final highRiskDiseases = diseases.where((d) => d.riskLevel > 0.6).toList();
    if (highRiskDiseases.isNotEmpty) {
      for (final disease in highRiskDiseases) {
        recommendations.add('${disease.name}: ${disease.preventionMeasures.first}');
      }
    }

    // Crop-specific advice
    recommendations.addAll(_getCropSpecificAdvice(cropType, weather));

    return recommendations.take(8).toList();
  }

  List<String> _getCropSpecificAdvice(String cropType, WeatherModel weather) {
    final advice = {
      'Maize': [
        'Scout for fall armyworm weekly during vegetative stage.',
        'Apply nitrogen fertilizer in split doses for better uptake.',
      ],
      'Rice': [
        'Maintain 5-10cm water depth in paddy fields.',
        'Monitor for stem borer activity during tillering stage.',
      ],
      'Cassava': [
        'Check for cassava mosaic disease symptoms on young leaves.',
        'Remove and destroy infected plants immediately.',
      ],
      'Yam': [
        'Ensure proper staking for vine support.',
        'Monitor for yam beetle and apply organic pesticides if needed.',
      ],
    };

    return advice[cropType] ?? ['Maintain general crop hygiene and proper spacing.'];
  }

  String _getDiseaseDescription(String disease) {
    final descriptions = {
      'Leaf Blight': 'A fungal disease causing brown spots and leaf death, thriving in warm humid conditions.',
      'Stem Rot': 'Bacterial or fungal infection affecting plant stems, leading to wilting and collapse.',
      'Mosaic Virus': 'Viral disease causing mottled yellow-green patterns on leaves, stunting growth.',
      'Bacterial Wilt': 'Rapid wilting caused by bacteria blocking water transport in the plant.',
      'Root Rot': 'Soil-borne pathogen attacking roots, causing poor nutrient uptake and wilting.',
      'Blast Disease': 'Devastating fungal disease causing lesions on leaves, stems, and grains.',
      'Brown Spot': 'Fungal infection creating brown oval spots on leaves, reducing photosynthesis.',
      'Sheath Blight': 'Fungal disease affecting leaf sheaths, forming irregular lesions.',
      'Anthracnose': 'Fungal disease causing dark sunken lesions on leaves, stems, and fruits.',
      'Downy Mildew': 'Fungal disease with white downy growth on leaf undersides.',
      'Rust Disease': 'Fungal infection producing rust-colored pustules on leaves and stems.',
      'Leaf Spot': 'Common fungal disease creating circular spots on foliage.',
      'Smut': 'Fungal disease producing black powdery spores, affecting grains.',
    };

    return descriptions[disease] ?? 'A disease affecting crop health and productivity.';
  }

  List<String> _getDiseaseSymptoms(String disease) {
    final symptoms = {
      'Leaf Blight': ['Brown or tan spots on leaves', 'Yellowing around spots', 'Premature leaf drop'],
      'Stem Rot': ['Soft, water-soaked stems', 'Plant wilting', 'Foul odor from affected areas'],
      'Mosaic Virus': ['Mottled yellow-green leaf pattern', 'Stunted growth', 'Reduced yield'],
      'Bacterial Wilt': ['Sudden wilting of leaves', 'Brown discoloration in stems', 'Plant death'],
      'Root Rot': ['Yellowing leaves', 'Stunted growth', 'Dark, mushy roots'],
      'Blast Disease': ['Diamond-shaped lesions', 'Gray centers with brown margins', 'Grain discoloration'],
      'Brown Spot': ['Circular brown spots', 'Yellow halos around spots', 'Leaf death'],
      'Sheath Blight': ['Oval lesions on sheaths', 'Gray-green water-soaked appearance', 'Upward spread'],
      'Anthracnose': ['Dark sunken lesions', 'Fruit rot', 'Premature leaf drop'],
    };

    return symptoms[disease] ?? ['Discoloration', 'Reduced vigor', 'Yield loss'];
  }

  List<String> _getPreventionMeasures(String disease) {
    final measures = {
      'Leaf Blight': ['Use resistant varieties', 'Apply fungicide preventively', 'Ensure proper spacing'],
      'Stem Rot': ['Improve drainage', 'Avoid over-watering', 'Use disease-free planting material'],
      'Mosaic Virus': ['Control insect vectors', 'Remove infected plants', 'Use certified virus-free seeds'],
      'Bacterial Wilt': ['Practice crop rotation', 'Sterilize tools', 'Use resistant varieties'],
      'Root Rot': ['Improve soil drainage', 'Avoid waterlogging', 'Use biocontrol agents'],
      'Blast Disease': ['Apply protective fungicides', 'Balance nitrogen fertilization', 'Use resistant varieties'],
      'Brown Spot': ['Maintain proper plant nutrition', 'Apply fungicide sprays', 'Remove infected debris'],
      'Sheath Blight': ['Reduce plant density', 'Apply fungicides at early stage', 'Manage water levels'],
    };

    return measures[disease] ?? ['Practice good sanitation', 'Monitor regularly', 'Use integrated pest management'];
  }

  String _getSeverityLevel(double riskLevel) {
    if (riskLevel < 0.3) return 'low';
    if (riskLevel < 0.5) return 'medium';
    if (riskLevel < 0.7) return 'high';
    return 'critical';
  }
}