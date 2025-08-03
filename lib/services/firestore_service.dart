import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/report_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Upload a new report
  Future<void> uploadReport(ReportModel report) async {
    await _firestore.collection('reports').add(report.toMap());
  }

  // Mark report as resolved
  Future<void> markReportResolved(String reportId) async {
    await _firestore.collection('reports').doc(reportId).update({
      'isResolved': true,
      'resolvedAt': Timestamp.now(),
    });
  }

  // Get all unresolved reports (for NGO admin)
  Stream<List<ReportModel>> getUnresolvedReports() {
    return _firestore
        .collection('reports')
        .where('isResolved', isEqualTo: false)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ReportModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  // Get reports submitted by a specific user
  Stream<List<ReportModel>> getUserReports(String userId) {
    return _firestore
        .collection('reports')
        .where('reporterId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ReportModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  // Get a single report by ID
  Future<ReportModel?> getReportById(String reportId) async {
    final doc = await _firestore.collection('reports').doc(reportId).get();
    if (doc.exists) {
      return ReportModel.fromMap(doc.data()!, doc.id);
    }
    return null;
  }
}
