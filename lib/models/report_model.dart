import 'package:cloud_firestore/cloud_firestore.dart';

class ReportModel {
  final String id;
  final String reportedBy; // user UID
  final String imageUrl;
  final String description;
  final double latitude;
  final double longitude;
  final Timestamp createdAt;
  final String status; // e.g. pending, rescued, matched

  ReportModel({
    required this.id,
    required this.reportedBy,
    required this.imageUrl,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
    required this.status,
  });

  factory ReportModel.fromMap(Map<String, dynamic> map, String id) {
    return ReportModel(
      id: id,
      reportedBy: map['reportedBy'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      description: map['description'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      createdAt: map['createdAt'] ?? Timestamp.now(),
      status: map['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'reportedBy': reportedBy,
      'imageUrl': imageUrl,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt,
      'status': status,
    };
  }
}
