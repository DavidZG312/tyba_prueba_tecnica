import 'package:equatable/equatable.dart';

class University extends Equatable {
  final String name;
  final String country;
  final String alphaTwoCode;
  final List<String> domains;
  final List<String> webPages;
  final String? stateProvince;
  final String? imagePath;
  final int? studentCount;

  const University({
    required this.name,
    required this.country,
    required this.alphaTwoCode,
    required this.domains,
    required this.webPages,
    this.stateProvince,
    this.imagePath,
    this.studentCount,
  });

  University copyWith({
    String? name,
    String? country,
    String? alphaTwoCode,
    List<String>? domains,
    List<String>? webPages,
    String? stateProvince,
    String? imagePath,
    int? studentCount,
  }) {
    return University(
      name: name ?? this.name,
      country: country ?? this.country,
      alphaTwoCode: alphaTwoCode ?? this.alphaTwoCode,
      domains: domains ?? this.domains,
      webPages: webPages ?? this.webPages,
      stateProvince: stateProvince ?? this.stateProvince,
      imagePath: imagePath ?? this.imagePath,
      studentCount: studentCount ?? this.studentCount,
    );
  }

  @override
  List<Object?> get props => [
    name,
    country,
    alphaTwoCode,
    domains,
    webPages,
    stateProvince,
    imagePath,
    studentCount,
  ];
}
