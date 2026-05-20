import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/permission_service.dart';
import '../theme/app_theme.dart';
import '../providers/user_provider.dart';
import 'dart:io';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _addressController;
  late TextEditingController _locationController;
  late TextEditingController _commoditiesController;
  String? _profilePicturePath;

  @override
  void initState() {
    super.initState();
    final provider = context.read<UserProvider>();
    _nameController = TextEditingController(text: provider.fullName);
    _addressController = TextEditingController(text: provider.businessAddress);
    _locationController = TextEditingController(text: provider.location);
    _commoditiesController = TextEditingController(text: provider.primaryCommodities.join(', '));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _locationController.dispose();
    _commoditiesController.dispose();
    super.dispose();
  }

  Future<void> _pickImageFromGallery() async {
    final status = await PermissionService().requestStorage();
    if (status.isGranted || status.isLimited) {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _profilePicturePath = image.path;
        });
      }
    } else if (status.isPermanentlyDenied) {
      _showPermissionDeniedDialog('Storage / Gallery');
    }
  }

  Future<void> _pickImageFromCamera() async {
    final status = await PermissionService().requestCamera();
    if (status.isGranted) {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        setState(() {
          _profilePicturePath = image.path;
        });
      }
    } else if (status.isPermanentlyDenied) {
      _showPermissionDeniedDialog('Camera');
    }
  }

  void _showPermissionDeniedDialog(String permissionName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$permissionName Permission Required'),
        content: Text('Please grant $permissionName permission in app settings to proceed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              PermissionService().openSettings();
            },
            child: const Text('Settings'),
          ),
        ],
      ),
    );
  }

  void _showPhotoSourceBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Select Profile Picture Source',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: AppTheme.primary),
              title: const Text('Take Photo (Camera)'),
              onTap: () {
                Navigator.pop(context);
                _pickImageFromCamera();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: AppTheme.primary),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(context);
                _pickImageFromGallery();
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userProvider = context.watch<UserProvider>();
    final role = userProvider.selectedRole;

    String dynamicField = 'Business Address';
    if (role == UserRole.farmer) {
      dynamicField = 'Farm Location (Geo-tag)';
    } else if (role == UserRole.driver) {
      dynamicField = 'Vehicle License Plate';
    }

    final currentImagePath = _profilePicturePath ?? userProvider.profilePictureUrl;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: GestureDetector(
              onTap: _showPhotoSourceBottomSheet,
              child: Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: currentImagePath.startsWith('http') 
                            ? NetworkImage(currentImagePath) as ImageProvider
                            : FileImage(File(currentImagePath)),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -4,
                    right: -4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppTheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.camera_alt, color: Colors.white, size: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Full Name / Company Name',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _addressController,
            decoration: InputDecoration(
              labelText: dynamicField,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _locationController,
            decoration: const InputDecoration(
              labelText: 'Location',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _commoditiesController,
            decoration: const InputDecoration(
              labelText: 'Primary Commodities (comma separated)',
            ),
          ),
          const SizedBox(height: 48),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final commodities = _commoditiesController.text
                    .split(',')
                    .map((e) => e.trim())
                    .where((e) => e.isNotEmpty)
                    .toList();

                context.read<UserProvider>().updateProfile(
                  newFullName: _nameController.text,
                  newBusinessAddress: _addressController.text,
                  newLocation: _locationController.text,
                  newProfilePictureUrl: _profilePicturePath,
                  newCommodities: commodities.isNotEmpty ? commodities : null,
                );
                Navigator.pop(context);
              },
              child: const Text('Save Changes'),
            ),
          ),
        ],
      ),
    );
  }
}
