import '../../domain/entities/university.dart';

class UniversityModel extends University {
  const UniversityModel({
    required super.name,
    required super.country,
    required super.alphaTwoCode,
    required super.domains,
    required super.webPages,
    super.stateProvince,
    super.imagePath,
    super.studentCount,
  });

  factory UniversityModel.fromJson(Map<String, dynamic> json) {
    return UniversityModel(
      name: json['name'] as String,
      country: json['country'] as String,
      alphaTwoCode: json['alpha_two_code'] as String,
      domains: List<String>.from(json['domains'] as List),
      webPages: List<String>.from(json['web_pages'] as List),
      stateProvince: json['state-province'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'country': country,
      'alpha_two_code': alphaTwoCode,
      'domains': domains,
      'web_pages': webPages,
      'state-province': stateProvince,
    };
  }
}
