// FILE: lib/citizen/screens/my_reports_screen.dart
import 'package:flutter/material.dart';
import '../../../models/report_model.dart';
import '../widgets/report_summary_card.dart';

class MyReportsScreen extends StatelessWidget {
  const MyReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data
    final reports = [
      ReportModel(
        description: 'Found a child near the park',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        imageUrl: '',
      ),
      ReportModel(
        description: 'Child wandering alone in the market',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        imageUrl: '',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("My Reports")),
      body: ListView.builder(
        itemCount: reports.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final report = reports[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ReportSummaryCard(
              report: report,
              onTap: () {
                // Show detailed view in future
              },
            ),
          );
        },
      ),
    );
  }
}
