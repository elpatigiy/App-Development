import 'package:flutter/material.dart';
import '../../components/admin_components.dart';
import '../../theme/app_theme.dart';

class AdminSecurityActivityScreen extends StatelessWidget {
  const AdminSecurityActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Security & Monitoring'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const AdminModuleHeader(
            title: 'Security',
            subtitle: 'Access logs and fraud detection alerts',
          ),
          const SizedBox(height: 24),
          
          _buildLogEntry('ADMIN LOGIN', 'SuperAdmin logged in from IP 192.168.1.1', '10:45 AM', Icons.login, Colors.green),
          _buildLogEntry('FAILED ATTEMPT', '3 failed logins for User ID #4421', '09:12 AM', Icons.warning, Colors.red),
          _buildLogEntry('PRICE LOCK', 'Admin approved price lock for ORD-002', '08:30 AM', Icons.lock, Colors.blue),
          _buildLogEntry('ROLE CHANGE', 'User "Mike Driver" updated to Verified', 'Yesterday', Icons.edit_note, Colors.orange),
        ],
      ),
    );
  }

  Widget _buildLogEntry(String type, String message, String time, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(type, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color)),
                Text(message, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          Text(time, style: const TextStyle(fontSize: 11, color: AppTheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}
