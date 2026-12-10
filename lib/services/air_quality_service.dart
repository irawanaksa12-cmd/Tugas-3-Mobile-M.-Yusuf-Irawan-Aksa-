import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/air_quality_model.dart';
import '../models/city_model.dart';

class AirQualityService {
  AirQualityService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<CityModel>> searchCities(String query) async {
    final trimmedQuery = query.trim();
    if (trimmedQuery.length < 2) {
      throw Exception('Masukkan minimal 2 karakter nama kota.');
    }

    final uri = Uri.https(
      'geocoding-api.open-meteo.com',
      '/v1/search',
      {
        'name': trimmedQuery,
        'count': '8',
        'language': 'id',
        'format': 'json',
      },
    );

    final response = await _client.get(uri).timeout(
          const Duration(seconds: 20),
        );

    if (response.statusCode != 200) {
      throw Exception('Gagal mencari kota. Kode: ${response.statusCode}.');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final results = decoded['results'] as List<dynamic>? ?? [];

    return results
        .whereType<Map<String, dynamic>>()
        .map(CityModel.fromJson)
        .toList(growable: false);
  }

  Future<AirQualityModel> getAirQuality(CityModel city) async {
    final uri = Uri.https(
      'air-quality-api.open-meteo.com',
      '/v1/air-quality',
      {
        'latitude': city.latitude.toString(),
        'longitude': city.longitude.toString(),
        'current':
            'us_aqi,pm2_5,pm10,carbon_monoxide,nitrogen_dioxide,sulphur_dioxide,ozone',
        'timezone': 'auto',
      },
    );

    final response = await _client.get(uri).timeout(
          const Duration(seconds: 20),
        );

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil data kualitas udara. Kode: ${response.statusCode}.');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final current = decoded['current'] as Map<String, dynamic>?;

    if (current == null) {
      throw Exception('Data kualitas udara untuk lokasi ini belum tersedia.');
    }

    return AirQualityModel.fromJson(current);
  }

  void dispose() {
    _client.close();
  }
}
