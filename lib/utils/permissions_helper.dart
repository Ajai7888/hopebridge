// FILE: utils/permissions_helper.dart

import 'package:permission_handler/permission_handler.dart';

class PermissionsHelper {
  static Future<bool> requestLocationPermission() async {
    final status = await Permission.location.request();
    return status.isGranted;
  }

  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  static Future<bool> checkAllPermissions() async {
    final locationStatus = await Permission.location.status;
    final cameraStatus = await Permission.camera.status;

    return locationStatus.isGranted && cameraStatus.isGranted;
  }

  static Future<void> openAppSettings() async {
    await openAppSettings();
  }
}
