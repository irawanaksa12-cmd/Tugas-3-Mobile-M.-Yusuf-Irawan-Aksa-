class CityModel {
  const CityModel({
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
    this.admin1,
  });

  final String name;
  final String country;
  final double latitude;
  final double longitude;
  final String? admin1;

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      name: json['name'] as String? ?? 'Unknown city',
      country: json['country'] as String? ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      admin1: json['admin1'] as String?,
    );
  }

  String get displayName {
    final region = admin1 == null || admin1!.isEmpty ? '' : ', $admin1';
    final countryName = country.isEmpty ? '' : ', $country';
    return '$name$region$countryName';
  }
}
