import 'package:equatable/equatable.dart';

class CropModel extends Equatable {
  final String id;
  final String name;
  final String scientificName;
  final String description;
  final List<String> commonDiseases;
  final String icon;

  const CropModel({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.commonDiseases,
    required this.icon,
  });

  @override
  List<Object?> get props => [id, name, scientificName, description, commonDiseases, icon];
}