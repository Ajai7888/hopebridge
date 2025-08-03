import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hopebridge/models/report_model.dart';
import '../services/firestore_service.dart';
import '../services/storage_service.dart';

final reportProvider = StateNotifierProvider<ReportNotifier, List<ReportModel>>(
  (ref) {
    return ReportNotifier();
  },
);

class ReportNotifier extends StateNotifier<List<ReportModel>> {
  final FirestoreService _firestore = FirestoreService();
  final StorageService _storage = StorageService();

  ReportNotifier() : super([]);

  Future<void> loadReports(String role, String? userId) async {
    final reports = await _firestore.fetchReports(role: role, userId: userId);
    state = reports;
  }

  Future<void> uploadNewReport({
    required File image,
    required double latitude,
    required double longitude,
    required String description,
    required String reportedBy,
  }) async {
    final imageUrl = await _storage.uploadReportImage(image, reportedBy);
    final report = ReportModel(
      imageUrl: imageUrl,
      location: {'latitude': latitude, 'longitude': longitude},
      description: description,
      status: 'pending',
      reportedBy: reportedBy,
      timestamp: DateTime.now(),
    );
    await _firestore.uploadReport(report);
    state = [...state, report];
  }

  Future<void> updateReportStatus(String reportId, String status) async {
    await _firestore.updateReportStatus(reportId, status);
    state = [
      for (final r in state)
        if (r.id == reportId) r.copyWith(status: status) else r,
    ];
  }
}
