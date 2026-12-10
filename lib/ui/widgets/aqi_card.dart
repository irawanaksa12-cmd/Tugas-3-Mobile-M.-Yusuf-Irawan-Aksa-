import 'package:flutter/material.dart';

import '../../models/air_quality_model.dart';

class AqiCard extends StatelessWidget {
  const AqiCard({required this.data, super.key});

  final AirQualityModel data;

  Color get _statusColor {
    final value = data.usAqi;
    if (value == null) return Colors.blueGrey;
    if (value <= 50) return const Color(0xFF16865B);
    if (value <= 100) return const Color(0xFFE0A020);
    if (value <= 150) return const Color(0xFFE87932);
    if (value <= 200) return const Color(0xFFD94B4B);
    if (value <= 300) return const Color(0xFF8956A8);
    return const Color(0xFF7B263D);
  }

  @override
  Widget build(BuildContext context) {
    final value = data.usAqi;
    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [_statusColor, _statusColor.withValues(alpha: 0.78)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.air_rounded, color: Colors.white),
                SizedBox(width: 8),
                Text(
                  'INDEKS KUALITAS UDARA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value == null ? '--' : value.round().toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 64,
                    height: 1,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(bottom: 8, left: 8),
                  child: Text(
                    'US AQI',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                data.category,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              data.advice,
              style: const TextStyle(color: Colors.white, height: 1.45),
            ),
          ],
        ),
      ),
    );
  }
}
