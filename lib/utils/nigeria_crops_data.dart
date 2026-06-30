import '../models/crop_model.dart';

class NigeriaCropsData {
  static final List<CropModel> crops = [
    const CropModel(
      id: 'maize',
      name: 'Maize',
      scientificName: 'Zea mays',
      description: 'Major staple crop in Nigeria, widely cultivated across all zones',
      commonDiseases: [
        'Leaf Blight',
        'Stem Rot',
        'Downy Mildew',
        'Rust Disease',
      ],
      icon: '🌽',
    ),
    const CropModel(
      id: 'rice',
      name: 'Rice',
      scientificName: 'Oryza sativa',
      description: 'Important cereal crop, grown in lowland and upland ecosystems',
      commonDiseases: [
        'Blast Disease',
        'Brown Spot',
        'Sheath Blight',
        'Bacterial Leaf Blight',
      ],
      icon: '🌾',
    ),
    const CropModel(
      id: 'cassava',
      name: 'Cassava',
      scientificName: 'Manihot esculenta',
      description: 'Most important root crop in Nigeria, drought-resistant',
      commonDiseases: [
        'Mosaic Virus',
        'Bacterial Blight',
        'Root Rot',
        'Anthracnose',
      ],
      icon: '🥔',
    ),
    const CropModel(
      id: 'yam',
      name: 'Yam',
      scientificName: 'Dioscorea spp.',
      description: 'Major tuber crop, Nigeria is world\'s largest producer',
      commonDiseases: [
        'Anthracnose',
        'Yam Mosaic Virus',
        'Dry Rot',
        'Leaf Spot',
      ],
      icon: '🍠',
    ),
    const CropModel(
      id: 'cowpea',
      name: 'Cowpea',
      scientificName: 'Vigna unguiculata',
      description: 'Important legume crop, rich in protein',
      commonDiseases: [
        'Bacterial Blight',
        'Leaf Spot',
        'Root Rot',
        'Mosaic Virus',
      ],
      icon: '🫘',
    ),
    const CropModel(
      id: 'sorghum',
      name: 'Sorghum',
      scientificName: 'Sorghum bicolor',
      description: 'Drought-tolerant cereal, important in northern Nigeria',
      commonDiseases: [
        'Leaf Blight',
        'Anthracnose',
        'Rust Disease',
        'Smut',
      ],
      icon: '🌾',
    ),
    const CropModel(
      id: 'millet',
      name: 'Millet',
      scientificName: 'Pennisetum glaucum',
      description: 'Hardy cereal crop, well-adapted to arid conditions',
      commonDiseases: [
        'Downy Mildew',
        'Smut',
        'Rust Disease',
        'Leaf Spot',
      ],
      icon: '🌾',
    ),
    const CropModel(
      id: 'groundnut',
      name: 'Groundnut',
      scientificName: 'Arachis hypogaea',
      description: 'Oilseed crop, widely grown in northern and central Nigeria',
      commonDiseases: [
        'Leaf Spot',
        'Rust Disease',
        'Root Rot',
        'Rosette Virus',
      ],
      icon: '🥜',
    ),
  ];

  static CropModel? getCropByName(String name) {
    try {
      return crops.firstWhere(
            (crop) => crop.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  static CropModel? getCropById(String id) {
    try {
      return crops.firstWhere((crop) => crop.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<String> getCropNames() {
    return crops.map((crop) => crop.name).toList();
  }
}