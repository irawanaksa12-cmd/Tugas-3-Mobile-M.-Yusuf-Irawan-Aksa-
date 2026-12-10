import 'package:flutter/material.dart';

import '../../models/air_quality_model.dart';
import '../../models/city_model.dart';
import '../../services/air_quality_service.dart';
import '../widgets/aqi_card.dart';
import '../widgets/pollutant_card.dart';
import '../widgets/search_city.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AirQualityService _service = AirQualityService();
  final TextEditingController _searchController =
      TextEditingController(text: 'Makassar');

  bool _isLoading = false;
  String? _errorMessage;
  CityModel? _selectedCity;
  AirQualityModel? _airQuality;
  List<CityModel> _cityResults = [];

  @override
  void initState() {
    super.initState();
    _searchCity();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _service.dispose();
    super.dispose();
  }

  Future<void> _searchCity() async {
    final query = _searchController.text.trim();
    if (query.length < 2) {
      setState(() {
        _errorMessage = 'Masukkan minimal 2 karakter nama kota.';
        _airQuality = null;
        _cityResults = [];
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _cityResults = [];
    });

    try {
      final cities = await _service.searchCities(query);
      if (!mounted) return;

      if (cities.isEmpty) {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Kota tidak ditemukan. Periksa ejaan nama kota.';
          _airQuality = null;
        });
        return;
      }

      if (cities.length == 1) {
        await _loadCity(cities.first);
      } else {
        setState(() {
          _cityResults = cities;
          _isLoading = false;
          _selectedCity = null;
          _airQuality = null;
        });
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = _cleanError(error);
        _airQuality = null;
      });
    }
  }

  Future<void> _loadCity(CityModel city) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _cityResults = [];
      _selectedCity = city;
      _airQuality = null;
    });

    try {
      final result = await _service.getAirQuality(city);
      if (!mounted) return;
      setState(() {
        _airQuality = result;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = _cleanError(error);
      });
    }
  }

  String _cleanError(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }

  String _formatTime(String value) {
    if (value == '-') return 'Waktu tidak tersedia';
    try {
      final dateTime = DateTime.parse(value);
      final local = dateTime.toLocal();
      final day = local.day.toString().padLeft(2, '0');
      final month = local.month.toString().padLeft(2, '0');
      final hour = local.hour.toString().padLeft(2, '0');
      final minute = local.minute.toString().padLeft(2, '0');
      return '$day/$month/${local.year} • $hour:$minute';
    } catch (_) {
      return value;
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = _airQuality;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Air Quality',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 21),
            ),
            Text(
              'ENVIRONMENTAL MONITORING',
              style: TextStyle(
                fontSize: 9,
                letterSpacing: 1.3,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            onPressed: _isLoading
                ? null
                : () {
                    if (_selectedCity != null) {
                      _loadCity(_selectedCity!);
                    } else {
                      _searchCity();
                    }
                  },
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            if (_selectedCity != null) {
              await _loadCity(_selectedCity!);
            } else {
              await _searchCity();
            }
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              const Text(
                'Periksa kualitas udara di kotamu.',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF667780),
                ),
              ),
              const SizedBox(height: 16),
              SearchCity(
                controller: _searchController,
                onSearch: _searchCity,
                isLoading: _isLoading,
              ),
              if (_cityResults.isNotEmpty) ...[
                const SizedBox(height: 18),
                const Text(
                  'Pilih lokasi',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
                const SizedBox(height: 8),
                ..._cityResults.map(
                  (city) => Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFFE3F2F0),
                        child: Icon(Icons.location_city, color: Color(0xFF087E78)),
                      ),
                      title: Text(
                        city.name,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(city.displayName),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _loadCity(city),
                    ),
                  ),
                ),
              ],
              if (_isLoading && _cityResults.isEmpty) ...[
                const SizedBox(height: 42),
                const Center(child: CircularProgressIndicator()),
                const SizedBox(height: 14),
                const Center(
                  child: Text(
                    'Mengambil data kualitas udara...',
                    style: TextStyle(color: Colors.black54),
                  ),
                ),
              ],
              if (_errorMessage != null) ...[
                const SizedBox(height: 22),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.cloud_off_rounded,
                          size: 42,
                          color: Color(0xFFD97736),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Data belum dapat ditampilkan',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _errorMessage!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 14),
                        FilledButton.icon(
                          onPressed: _isLoading ? null : _searchCity,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              if (data != null && _selectedCity != null) ...[
                const SizedBox(height: 22),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Color(0xFF087E78)),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        _selectedCity!.displayName,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 17,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                AqiCard(data: data),
                const SizedBox(height: 22),
                const Text(
                  'Konsentrasi Polutan',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF172B36),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Nilai konsentrasi dalam mikrogram per meter kubik (µg/m³).',
                  style: TextStyle(fontSize: 11, color: Colors.black54),
                ),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.45,
                  children: [
                    PollutantCard(
                      name: 'PM2.5',
                      fullName: 'Partikel halus',
                      value: data.pm25,
                    ),
                    PollutantCard(
                      name: 'PM10',
                      fullName: 'Partikel inhalabel',
                      value: data.pm10,
                    ),
                    PollutantCard(
                      name: 'CO',
                      fullName: 'Karbon monoksida',
                      value: data.carbonMonoxide,
                    ),
                    PollutantCard(
                      name: 'NO₂',
                      fullName: 'Nitrogen dioksida',
                      value: data.nitrogenDioxide,
                    ),
                    PollutantCard(
                      name: 'SO₂',
                      fullName: 'Sulfur dioksida',
                      value: data.sulphurDioxide,
                    ),
                    PollutantCard(
                      name: 'O₃',
                      fullName: 'Ozon',
                      value: data.ozone,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.schedule, color: Color(0xFF087E78)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Waktu data',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _formatTime(data.time),
                                style: const TextStyle(
                                  color: Colors.black54,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              const Text(
                'Sumber data: Open-Meteo Air Quality API. Data merupakan estimasi model atmosfer dan bukan pengukuran langsung sensor di lokasi.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 10, color: Colors.black45, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
