import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/permission_service.dart';
import '../theme/app_theme.dart';
import '../services/insforge_service.dart';

class SellListingScreen extends StatefulWidget {
  const SellListingScreen({super.key});

  @override
  State<SellListingScreen> createState() => _SellListingScreenState();
}

class _SellListingScreenState extends State<SellListingScreen> {
  final _insforge = InsForgeService();
  bool _isSubmitting = false;
  final List<XFile> _pickedImages = [];
  final ImagePicker _picker = ImagePicker();

  final _commodityController = TextEditingController();
  final _priceController = TextEditingController();
  final _offerController = TextEditingController();
  final _unitController = TextEditingController();
  final _quantityController = TextEditingController();
  final _locationController = TextEditingController();
  String _category = 'Grains';

  Future<void> _pickImageFromGallery() async {
    final status = await PermissionService().requestStorage();
    if (status.isGranted || status.isLimited) {
      final List<XFile> images = await _picker.pickMultiImage();
      if (images.isNotEmpty) {
        setState(() {
          _pickedImages.addAll(images);
        });
      }
    } else if (status.isPermanentlyDenied) {
      _showPermissionDeniedDialog('Storage / Gallery');
    }
  }

  Future<void> _pickImageFromCamera() async {
    final status = await PermissionService().requestCamera();
    if (status.isGranted) {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        setState(() {
          _pickedImages.add(image);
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
                'Select Photo Source',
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post New Listing'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildCard(
            title: 'Commodity Details',
            child: Column(
              children: [
                _buildTextField('COMMODITY NAME', 'e.g. Premium Soybeans', controller: _commodityController),
                const SizedBox(height: 16),
                _buildDropdown('CATEGORY', ['Grains', 'Tubers', 'Cash Crops', 'Pulses'], (val) => setState(() => _category = val!)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildTextField('MARKET PRICE (₦)', '0.00', keyboardType: TextInputType.number, controller: _priceController)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildTextField('YOUR OFFER (₦)', 'Negotiable', keyboardType: TextInputType.number, controller: _offerController)),
                  ],
                ),
                const SizedBox(height: 16),
                _buildTextField('UNIT', 'e.g. MT', controller: _unitController),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildCard(
            title: 'Availability & Location',
            child: Column(
              children: [
                _buildTextField('AVAILABLE QUANTITY', 'e.g. 500', keyboardType: TextInputType.number, controller: _quantityController),
                const SizedBox(height: 16),
                _buildTextField('ORIGIN/LOCATION', 'e.g. Kano, Nigeria', controller: _locationController),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildPhotoUpload(),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: _isSubmitting ? null : _handleSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: _isSubmitting 
              ? const CircularProgressIndicator(color: Colors.white) 
              : const Text('Post Listing', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Future<void> _handleSubmit() async {
    if (_commodityController.text.isEmpty || _priceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill in all required fields')));
      return;
    }

    setState(() => _isSubmitting = true);

    final listing = {
      'commodity': _commodityController.text,
      'category': _category,
      'price': double.tryParse(_priceController.text) ?? 0.0,
      'offered_price': double.tryParse(_offerController.text),
      'quantity': double.tryParse(_quantityController.text) ?? 0.0,
      'unit': _unitController.text,
      'location': _locationController.text,
      'admin_negotiation_status': 'PENDING',
      'is_approved': false,
      'timeout_at': DateTime.now().add(const Duration(hours: 48)).toIso8601String(),
    };

    final result = await _insforge.createListing(listing);

    if (mounted) {
      setState(() => _isSubmitting = false);
      if (result['error'] == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Listing posted! Admin will be notified for negotiation.')),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${result['error']}')),
        );
      }
    }
  }

  Widget _buildCard({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  Widget _buildTextField(String label, String hint, {TextInputType? keyboardType, TextEditingController? controller}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: AppTheme.surfaceContainerLow,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown(String label, List<String> options, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: _category,
              items: options.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPhotoUpload() {
    return GestureDetector(
      onTap: _showPhotoSourceBottomSheet,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.outlineVariant, style: BorderStyle.solid),
        ),
        child: Column(
          children: [
            if (_pickedImages.isEmpty) ...[
              Icon(Icons.add_a_photo, size: 48, color: AppTheme.outline),
              const SizedBox(height: 12),
              const Text(
                'Upload Commodity Photos',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'Add clear photos of your stock.',
                style: TextStyle(fontSize: 12, color: AppTheme.onSurfaceVariant),
              ),
            ] else ...[
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _pickedImages.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              File(_pickedImages[index].path),
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _pickedImages.removeAt(index);
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                                child: const Icon(Icons.close, color: Colors.white, size: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Tap to add more photos',
                style: TextStyle(fontSize: 12, color: AppTheme.primary, fontWeight: FontWeight.bold),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

