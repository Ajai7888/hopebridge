// FILE: shared/widgets/location_card.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LocationCard extends StatelessWidget {
  final String locationName;
  final DateTime timestamp;
  final String description;

  const LocationCard({
    super.key,
    required this.locationName,
    required this.timestamp,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final formattedTime = DateFormat('yyyy-MM-dd – kk:mm').format(timestamp);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        title: Text(
          locationName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(description),
            const SizedBox(height: 4),
            Text(
              formattedTime,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
