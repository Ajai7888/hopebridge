import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final _uuid = const Uuid();

  // Upload report image and return URL
  Future<String> uploadReportImage(File file, String userId) async {
    final String fileId = _uuid.v4();
    final ref = _storage.ref().child('reports/$userId/$fileId.jpg');
    await ref.putFile(file);
    return await ref.getDownloadURL();
  }

  // Optional: Delete image if needed
  Future<void> deleteImage(String url) async {
    try {
      final ref = _storage.refFromURL(url);
      await ref.delete();
    } catch (e) {
      // You might log the error or ignore based on app logic
    }
  }
}
