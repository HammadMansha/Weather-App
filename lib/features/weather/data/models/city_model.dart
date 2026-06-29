import '../../domain/entities/city.dart';

class CityModel extends City {
  const CityModel({
    required super.name,
    required super.country,
    required super.latitude,
    required super.longitude,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      name: (json['name'] ?? '') as String,
      country: (json['country'] ?? '') as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }
}
