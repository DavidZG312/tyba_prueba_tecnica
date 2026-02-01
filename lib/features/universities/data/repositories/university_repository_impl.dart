import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/university_model.dart';
import '../../domain/repositories/university_repository.dart';
import '../../domain/entities/university.dart';

class UniversityRepositoryImpl implements UniversityRepository {
  final http.Client client;
  static const String _url =
      'https://tyba-assets.s3.amazonaws.com/FE-Engineer-test/universities.json';

  UniversityRepositoryImpl({required this.client});

  @override
  Future<List<University>> getUniversities() async {
    final response = await client.get(Uri.parse(_url));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => UniversityModel.fromJson(json)).toList();
    } else {
      throw Exception('Fallo al obtener las universidades.');
    }
  }
}
