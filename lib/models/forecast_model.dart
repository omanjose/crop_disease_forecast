import 'package:equatable/equatable.dart';
import 'disease_model.dart';

class ForecastModel extends Equatable {
  final String id;
  final String cropType;
  final String location;
  final DateTime timestamp;
  final double overallRiskScore; // 0.0 to 1.0
  final List<DiseaseModel> diseases;
  final Map<String, dynamic> environmentalFactors;
  final List<String> recommendations;
  final Map<String, double> riskTrend; // date -> risk score

  const ForecastModel({
    required this.id,
    required this.cropType,
    required this.location,
    required this.timestamp,
    required this.overallRiskScore,
    required this.diseases,
    required this.environmentalFactors,
    required this.recommendations,
    required this.riskTrend,
  });

  String get riskLevel {
    if (overallRiskScore < 0.3) return 'Low';
    if (overallRiskScore < 0.5) return 'Moderate';
    if (overallRiskScore < 0.7) return 'High';
    return 'Critical';
  }

  @override
  List<Object?> get props => [
    id,
    cropType,
    location,
    timestamp,
    overallRiskScore,
    diseases,
    environmentalFactors,
    recommendations,
    riskTrend,
  ];
}