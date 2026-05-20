import 'dart:io';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  // Singleton pattern
  static final PermissionService _instance = PermissionService._internal();
  factory PermissionService() => _instance;
  PermissionService._internal();

  /// Check the status of a specific permission
  Future<PermissionStatus> getStatus(Permission permission) async {
    return await permission.status;
  }

  /// Request a specific permission
  Future<PermissionStatus> request(Permission permission) async {
    return await permission.request();
  }

  /// Open application system settings
  Future<bool> openSettings() async {
    return await openAppSettings();
  }

  /// Specific helper for Location Permission
  Future<PermissionStatus> requestLocation() async {
    // We request WhenInUse location first, which is standard
    return await Permission.location.request();
  }

  /// Specific helper for Camera Permission
  Future<PermissionStatus> requestCamera() async {
    return await Permission.camera.request();
  }

  /// Specific helper for Storage / Photos Permission (handles platform differences)
  Future<PermissionStatus> requestStorage() async {
    if (Platform.isAndroid) {
      // On Android 13+ (SDK 33+), Permission.storage doesn't work; we must request Permission.photos
      // We can try to request both, or check status
      final storageStatus = await Permission.storage.status;
      if (storageStatus.isGranted) {
        return storageStatus;
      }

      // Try requesting storage permission
      final status = await Permission.storage.request();
      if (status.isGranted) {
        return status;
      }

      // If denied, we request photos permission (for Android 13+)
      return await Permission.photos.request();
    } else {
      // iOS uses Photo Library permission
      return await Permission.photos.request();
    }
  }

  /// Check storage status specifically
  Future<PermissionStatus> getStorageStatus() async {
    if (Platform.isAndroid) {
      final storageStatus = await Permission.storage.status;
      if (storageStatus.isGranted) return storageStatus;
      return await Permission.photos.status;
    } else {
      return await Permission.photos.status;
    }
  }

  /// Specific helper for Notification Permission
  Future<PermissionStatus> requestNotifications() async {
    return await Permission.notification.request();
  }
}
