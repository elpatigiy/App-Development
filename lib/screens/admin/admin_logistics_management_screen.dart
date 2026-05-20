import 'package:flutter/material.dart';
import '../../components/admin_components.dart';
import '../../theme/app_theme.dart';

class AdminLogisticsManagementScreen extends StatelessWidget {
  const AdminLogisticsManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Logistics Management'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const AdminModuleHeader(
            title: 'Fleet & Tracking',
            subtitle: 'Monitor truck activity and shipment status',
          ),
          const SizedBox(height: 24),
          
          // Mock Map Placeholder
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: AppTheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.outlineVariant),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map, size: 48, color: AppTheme.onSurfaceVariant),
                  SizedBox(height: 8),
                  Text('Live Fleet Map', style: TextStyle(color: AppTheme.onSurfaceVariant, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 32),
          
          Text('Active Deliveries', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          
          _buildLogisticsCard(
            context,
            'TRK-902',
            'Sani Mohammed',
            'Lagos ➔ Kano',
            'In Transit',
            0.65,
          ),
          _buildLogisticsCard(
            context,
            'TRK-114',
            'Ibrahim Yusuf',
            'Ibadan ➔ Abuja',
            'Loading',
            0.15,
          ),
        ],
      ),
    );
  }

  Widget _buildLogisticsCard(BuildContext context, String id, String driver, String route, String status, double progress) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.local_shipping, color: AppTheme.primary),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(id, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text('Driver: $driver', style: const TextStyle(fontSize: 12, color: AppTheme.onSurfaceVariant)),
                    ],
                  ),
                ],
              ),
              AdminStatusBadge(status: status),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.route, size: 14, color: AppTheme.secondary),
              const SizedBox(width: 8),
              Text(route, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppTheme.background,
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }
}
