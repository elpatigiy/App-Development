import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: Text(
          'AgriCommodityConnect',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
        actions: const [],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCapacityCard(theme),
          const SizedBox(height: 16),
          _buildHealthCard(theme),
          const SizedBox(height: 24),
          _buildFilters(theme),
          const SizedBox(height: 24),
          _buildListHeader(theme),
          const SizedBox(height: 8),
          _buildInventoryItem(
            title: 'Golden\nMaize\n(Batch\n#ZM-902)',
            subtitle: 'Valley View\nFarms,\nDistrict 4',
            weight: '12.5\nMT',
            status: 'Approved',
            statusColor: const Color(0xFF4C7B38),
            iconColor: Colors.amber,
            theme: theme,
          ),
          _buildInventoryItem(
            title: 'Durum\nWheat\n(#WH-218)',
            subtitle: 'Riverbend\nCollective',
            weight: '8.2\nMT',
            status: 'Pending\nQuality\nTest',
            statusColor: AppTheme.secondary,
            iconColor: Colors.brown,
            theme: theme,
          ),
          _buildInventoryItem(
            title: 'Soybeans\n(#SB-054)',
            subtitle: 'EcoGrow\nPlantation',
            weight: '24.0\nMT',
            status: 'Ready\nfor\nShipping',
            statusColor: AppTheme.primary,
            iconColor: Colors.orange.shade200,
            hasTruckIcon: true,
            theme: theme,
          ),
          _buildInventoryItem(
            title: 'Long\nGrain\nRice\n(#RC-881)',
            subtitle: 'Sunrise\nPaddy\nFields',
            weight: '15.7\nMT',
            status: 'Approved',
            statusColor: const Color(0xFF4C7B38),
            iconColor: Colors.brown.shade300,
            theme: theme,
          ),
          const SizedBox(height: 80), // Space for FAB
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.qr_code_scanner),
        label: const Text('Scan New Batch', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildCapacityCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('CURRENT UTILIZATION', style: theme.textTheme.labelSmall?.copyWith(color: const Color(0xFF8B4513), fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 8),
          Text('Total Capacity\nUsed (%)', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, height: 1.2)),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('72.4', style: theme.textTheme.displayLarge?.copyWith(color: AppTheme.primary, fontSize: 56, fontWeight: FontWeight.w900)),
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Text('%', style: theme.textTheme.headlineSmall?.copyWith(color: AppTheme.primary, fontWeight: FontWeight.bold)),
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 6,
                        decoration: BoxDecoration(color: AppTheme.secondary, borderRadius: const BorderRadius.horizontal(left: Radius.circular(3))),
                      ),
                      Container(
                        width: 24,
                        height: 6,
                        decoration: BoxDecoration(color: AppTheme.surfaceContainerHighest, borderRadius: const BorderRadius.horizontal(right: Radius.circular(3))),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('14,480', style: theme.textTheme.labelSmall?.copyWith(fontSize: 9, fontWeight: FontWeight.bold)),
                          Text('Tons\nStored', style: theme.textTheme.labelSmall?.copyWith(fontSize: 8, color: AppTheme.onSurfaceVariant)),
                        ],
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('20,000', style: theme.textTheme.labelSmall?.copyWith(fontSize: 9, fontWeight: FontWeight.bold)),
                          Text('Tons\nCapacity', style: theme.textTheme.labelSmall?.copyWith(fontSize: 8, color: AppTheme.onSurfaceVariant)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHealthCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Inventory Health', style: theme.textTheme.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildHealthRow('Pending Quality', '12 BATCHES', AppTheme.secondary, theme),
          const SizedBox(height: 12),
          _buildHealthRow('Certified Ready', '48 BATCHES', const Color(0xFF6B5A39), theme),
          const SizedBox(height: 12),
          _buildHealthRow('Outbound Today', '5 TRUCKS', AppTheme.primaryContainer.withOpacity(0.3), theme),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.primary,
              minimumSize: const Size(double.infinity, 48),
            ),
            child: const Text('Generate Report'),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthRow(String label, String badge, Color badgeColor, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(badge, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildSearchBar(ThemeData theme) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search by batch ID, commodity, or farm...',
        hintStyle: TextStyle(color: AppTheme.onSurfaceVariant.withOpacity(0.5), fontSize: 13),
        prefixIcon: const Icon(Icons.search, color: AppTheme.onSurfaceVariant),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildFilters(ThemeData theme) {
    return Row(
      children: [
        _buildFilterChip(Icons.filter_list, 'Filter'),
        const SizedBox(width: 8),
        _buildFilterChip(Icons.sort, 'Recent First'),
      ],
    );
  }

  Widget _buildFilterChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerHighest.withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppTheme.onSurface),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildListHeader(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text('COMMODITY &\nORIGIN', style: theme.textTheme.labelSmall?.copyWith(fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.bold))),
          Expanded(flex: 2, child: Text('BATCH\nWEIGHT', style: theme.textTheme.labelSmall?.copyWith(fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.bold))),
          Expanded(flex: 3, child: Text('CURRENT\nSTATUS', style: theme.textTheme.labelSmall?.copyWith(fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.bold))),
          Expanded(flex: 2, child: Text('ACTION', textAlign: TextAlign.right, style: theme.textTheme.labelSmall?.copyWith(fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }

  Widget _buildInventoryItem({
    required String title,
    required String subtitle,
    required String weight,
    required String status,
    required Color statusColor,
    required Color iconColor,
    bool hasTruckIcon = false,
    required ThemeData theme,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 16,
            height: 32,
            decoration: BoxDecoration(color: iconColor, borderRadius: BorderRadius.circular(4)),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold, fontSize: 11)),
                const SizedBox(height: 4),
                Text(subtitle, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant, fontSize: 9)),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(weight, style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (hasTruckIcon) const Padding(padding: EdgeInsets.only(right: 4), child: Icon(Icons.local_shipping, color: Colors.white, size: 10)),
                  Flexible(child: Text(status, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold))),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text('View\nCertificate', textAlign: TextAlign.right, style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, decoration: TextDecoration.underline, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
