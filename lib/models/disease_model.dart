import 'package:equatable/equatable.dart';

class DiseaseModel extends Equatable {
  final String id;
  final String name;
  final String description;
  final double riskLevel; // 0.0 to 1.0
  final List<String> symptoms;
  final List<String> preventionMeasures;
  final String severity; // low, medium, high, critical

  const DiseaseModel({
    required this.id,
    required this.name,
    required this.description,
    required this.riskLevel,
    required this.symptoms,
    required this.preventionMeasures,
    required this.severity,
  });

  String get riskCategory {
    if (riskLevel < 0.3) return 'Low Risk';
    if (riskLevel < 0.5) return 'Moderate Risk';
    if (riskLevel < 0.7) return 'High Risk';
    return 'Critical Risk';
  }

  @override
  List<Object?> get props => [id, name, description, riskLevel, symptoms, preventionMeasures, severity];
}