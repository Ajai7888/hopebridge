// FILE: /lib/providers/face_match_provider.dart
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/face_recognition_service.dart';

final faceMatchProvider = FutureProvider.family<bool, FaceMatchParams>((
  ref,
  params,
) async {
  final faceService = FaceRecognitionService();
  return await faceService.compareFaces(params.image1, params.image2);
});

class FaceMatchParams {
  final File image1;
  final File image2;

  FaceMatchParams({required this.image1, required this.image2});
}
