import 'package:flutter/material.dart';

class PollutantCard extends StatelessWidget {
  const PollutantCard({
    required this.name,
    required this.fullName,
    required this.value,
    super.key,
  });

  final String name;
  final String fullName;
  final double? value;

  @override
  Widget build(BuildContext context) {
    final formattedValue = value == null ? '--' : value!.toStringAsFixed(1);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: Color(0xFF087E78),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              fullName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, color: Colors.black54),
            ),
            const Spacer(),
            Text(
              formattedValue,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w700,
                color: Color(0xFF172B36),
              ),
            ),
            const Text(
              'µg/m³',
              style: TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
