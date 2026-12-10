class AirQualityModel {
  const AirQualityModel({
    required this.usAqi,
    required this.pm25,
    required this.pm10,
    required this.carbonMonoxide,
    required this.nitrogenDioxide,
    required this.sulphurDioxide,
    required this.ozone,
    required this.time,
  });

  final double? usAqi;
  final double? pm25;
  final double? pm10;
  final double? carbonMonoxide;
  final double? nitrogenDioxide;
  final double? sulphurDioxide;
  final double? ozone;
  final String time;

  factory AirQualityModel.fromJson(Map<String, dynamic> json) {
    double? readValue(String key) {
      final value = json[key];
      return value is num ? value.toDouble() : null;
    }

    return AirQualityModel(
      usAqi: readValue('us_aqi'),
      pm25: readValue('pm2_5'),
      pm10: readValue('pm10'),
      carbonMonoxide: readValue('carbon_monoxide'),
      nitrogenDioxide: readValue('nitrogen_dioxide'),
      sulphurDioxide: readValue('sulphur_dioxide'),
      ozone: readValue('ozone'),
      time: json['time'] as String? ?? '-',
    );
  }

  String get category {
    final value = usAqi;
    if (value == null) return 'Tidak tersedia';
    if (value <= 50) return 'Baik';
    if (value <= 100) return 'Sedang';
    if (value <= 150) return 'Tidak sehat untuk kelompok sensitif';
    if (value <= 200) return 'Tidak sehat';
    if (value <= 300) return 'Sangat tidak sehat';
    return 'Berbahaya';
  }

  String get advice {
    final value = usAqi;
    if (value == null) return 'Data indeks kualitas udara belum tersedia.';
    if (value <= 50) return 'Kualitas udara baik. Aktivitas luar ruangan umumnya aman dilakukan.';
    if (value <= 100) return 'Kualitas udara cukup baik. Kelompok yang sangat sensitif dapat mengurangi aktivitas berat di luar ruangan.';
    if (value <= 150) return 'Kelompok sensitif sebaiknya membatasi aktivitas berat di luar ruangan.';
    if (value <= 200) return 'Kurangi aktivitas luar ruangan yang berkepanjangan. Pertimbangkan menggunakan masker jika harus keluar.';
    if (value <= 300) return 'Hindari aktivitas luar ruangan. Kelompok sensitif sebaiknya tetap berada di dalam ruangan.';
    return 'Hindari aktivitas luar ruangan dan ikuti informasi kesehatan dari otoritas setempat.';
  }
}
