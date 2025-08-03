import 'package:flutter/material.dart';
import 'package:hopebridge/features/admin/widgets/report_tile.dart';
import 'package:hopebridge/shared/widgets/loading_overlay.dart';
import 'package:hopebridge/models/report_model.dart'; // Needed for ReportModel
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: false, // Add state later
      child: Scaffold(
        appBar: AppBar(title: const Text("Admin Dashboard")),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: 5, // sample count
          itemBuilder: (context, index) {
            final dummyReport = ReportModel(
              id: 'report_$index',
              reportedBy: 'user_$index',
              imageUrl: 'https://via.placeholder.com/150',
              description: 'Lost child near area $index',
              latitude: 12.34,
              longitude: 56.78,
              createdAt: Timestamp.now(),
              status: index % 2 == 0 ? 'pending' : 'rescued',
            );

            return ReportTile(
              report: dummyReport,
              onTap: () {
                // Navigate or show details
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped on report ${dummyReport.id}')),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
