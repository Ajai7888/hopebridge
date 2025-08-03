// FILE: /lib/admin/screens/report_details_screen.dart
import 'package:flutter/material.dart';
import 'package:hopebridge/features/admin/widgets/rescue_status_chip.dart';
//import 'package:hopebridge_admin/shared/widgets/rescue_status_chip.dart';

class ReportDetailsScreen extends StatelessWidget {
  final String reportId;

  const ReportDetailsScreen({super.key, required this.reportId});

  @override
  Widget build(BuildContext context) {
    // Mock report data
    final reportData = {
      'photoUrl': 'https://via.placeholder.com/150',
      'description':
          'Young boy found near city park, wearing red shirt and blue jeans.',
      'location': 'City Park, Downtown',
      'status': 'Pending Rescue',
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Report Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                reportData['photoUrl']!,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text(
                  "Status:",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 8),
                RescueStatusChip(status: reportData['status']!),
              ],
            ),
            const SizedBox(height: 16),
            Text("Location:", style: Theme.of(context).textTheme.titleMedium),
            Text(reportData['location']!, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            Text(
              "Description:",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              reportData['description']!,
              style: const TextStyle(fontSize: 16),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                // Trigger rescue flow
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size.fromHeight(50),
              ),
              child: const Text("Mark as Rescued"),
            ),
          ],
        ),
      ),
    );
  }
}
