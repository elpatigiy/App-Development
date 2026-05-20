import 'dart:io';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/permission_service.dart';
import '../theme/app_theme.dart';

class PermissionSettingsScreen extends StatefulWidget {
  const PermissionSettingsScreen({super.key});

  @override
  State<PermissionSettingsScreen> createState() => _PermissionSettingsScreenState();
}

class _PermissionSettingsScreenState extends State<PermissionSettingsScreen> with WidgetsBindingObserver {
  final PermissionService _permissionService = PermissionService();

  PermissionStatus _locationStatus = PermissionStatus.denied;
  PermissionStatus _cameraStatus = PermissionStatus.denied;
  PermissionStatus _storageStatus = PermissionStatus.denied;
  PermissionStatus _notificationStatus = PermissionStatus.denied;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshPermissions();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Refresh permissions automatically when returning from background / system settings
    if (state == AppLifecycleState.resumed) {
      _refreshPermissions();
    }
  }

  Future<void> _refreshPermissions() async {
    setState(() => _isLoading = true);
    
    final location = await _permissionService.getStatus(Permission.location);
    final camera = await _permissionService.getStatus(Permission.camera);
    final storage = await _permissionService.getStorageStatus();
    final notification = await _permissionService.getStatus(Permission.notification);

    if (mounted) {
      setState(() {
        _locationStatus = location;
        _cameraStatus = camera;
        _storageStatus = storage;
        _notificationStatus = notification;
        _isLoading = false;
      });
    }
  }

  Future<void> _requestPermission(String type) async {
    PermissionStatus newStatus;
    
    switch (type) {
      case 'location':
        newStatus = await _permissionService.requestLocation();
        setState(() => _locationStatus = newStatus);
        break;
      case 'camera':
        newStatus = await _permissionService.requestCamera();
        setState(() => _cameraStatus = newStatus);
        break;
      case 'storage':
        newStatus = await _permissionService.requestStorage();
        setState(() => _storageStatus = newStatus);
        break;
      case 'notification':
        newStatus = await _permissionService.requestNotifications();
        setState(() => _notificationStatus = newStatus);
        break;
    }
    
    _refreshPermissions();
  }

  Future<void> _requestAllPermissions() async {
    // Request sequentially
    await _permissionService.requestLocation();
    await _permissionService.requestCamera();
    await _permissionService.requestStorage();
    await _permissionService.requestNotifications();
    _refreshPermissions();
  }

  Widget _getStatusBadge(PermissionStatus status) {
    Color bgColor;
    Color textColor;
    String label;
    IconData icon;

    switch (status) {
      case PermissionStatus.granted:
        bgColor = const Color(0xFFE8F5E9);
        textColor = const Color(0xFF2E7D32);
        label = 'Granted';
        icon = Icons.check_circle;
        break;
      case PermissionStatus.denied:
        bgColor = const Color(0xFFFFF3E0);
        textColor = const Color(0xFFE65100);
        label = 'Not Granted';
        icon = Icons.info_outline;
        break;
      case PermissionStatus.permanentlyDenied:
        bgColor = const Color(0xFFFFEBEE);
        textColor = const Color(0xFFC62828);
        label = 'Blocked';
        icon = Icons.block;
        break;
      case PermissionStatus.limited:
        bgColor = const Color(0xFFE3F2FD);
        textColor = const Color(0xFF1565C0);
        label = 'Limited';
        icon = Icons.star_half;
        break;
      case PermissionStatus.restricted:
      default:
        bgColor = const Color(0xFFECEFF1);
        textColor = const Color(0xFF37474F);
        label = 'Restricted';
        icon = Icons.lock_outline;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionCard({
    required String title,
    required String description,
    required IconData icon,
    required PermissionStatus status,
    required VoidCallback onRequest,
  }) {
    final isBlocked = status == PermissionStatus.permanentlyDenied;
    final isGranted = status == PermissionStatus.granted || status == PermissionStatus.limited;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.01),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppTheme.primary, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.onSurface,
                  ),
                ),
              ),
              _getStatusBadge(status),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (isBlocked)
                TextButton.icon(
                  onPressed: () => _permissionService.openSettings(),
                  icon: const Icon(Icons.settings, size: 16),
                  label: const Text('Open App Settings'),
                  style: TextButton.styleFrom(foregroundColor: AppTheme.secondary),
                )
              else if (!isGranted)
                ElevatedButton(
                  onPressed: onRequest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Grant Access', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                )
              else
                Row(
                  children: [
                    const Icon(Icons.check, color: Colors.green, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      'Ready to use',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('App Permissions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshPermissions,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.security, color: AppTheme.primary, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Configure platform permissions below to ensure all features of AgriTrade Connect run correctly on your device.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppTheme.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildPermissionCard(
                  title: 'Location Services',
                  description: 'Used to display nearest aggregation centers, calculate transport distances, and monitor logistics updates.',
                  icon: Icons.location_on,
                  status: _locationStatus,
                  onRequest: () => _requestPermission('location'),
                ),
                _buildPermissionCard(
                  title: 'Camera Access',
                  description: 'Required to snap fresh photos of your crop stock directly when creating new market listings.',
                  icon: Icons.camera_alt,
                  status: _cameraStatus,
                  onRequest: () => _requestPermission('camera'),
                ),
                _buildPermissionCard(
                  title: 'Photo Library & Storage',
                  description: 'Required to select commodity images from your photo gallery and update profile pictures.',
                  icon: Icons.photo_library,
                  status: _storageStatus,
                  onRequest: () => _requestPermission('storage'),
                ),
                _buildPermissionCard(
                  title: 'Push Notifications',
                  description: 'Ensures you never miss price changes, listing approvals, negotiation counters, or delivery completions.',
                  icon: Icons.notifications,
                  status: _notificationStatus,
                  onRequest: () => _requestPermission('notification'),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _requestAllPermissions,
                  icon: const Icon(Icons.done_all),
                  label: const Text('Request Remaining Permissions'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    minimumSize: const Size(double.infinity, 54),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => _permissionService.openSettings(),
                  child: const Text('Open System App Settings'),
                ),
                const SizedBox(height: 32),
              ],
            ),
    );
  }
}
