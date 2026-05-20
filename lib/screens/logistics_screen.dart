import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/insforge_service.dart';

class LogisticsScreen extends StatefulWidget {
  const LogisticsScreen({super.key});

  @override
  State<LogisticsScreen> createState() => _LogisticsScreenState();
}

class _LogisticsScreenState extends State<LogisticsScreen> {
  final _insforge = InsForgeService();
  bool _isLoading = true;
  List<dynamic> _jobs = [];
  double _fuelPrice = 200.0;
  double _baseRate = 50.0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final jobsRes = await _insforge.getLogisticsJobs();
    final settingsRes = await _insforge.getSettings();
    
    if (mounted) {
      setState(() {
        _jobs = jobsRes['data'] ?? [];
        final settings = settingsRes['data'] ?? [];
        for (var s in settings) {
          if (s['key'] == 'fuel_price') _fuelPrice = double.tryParse(s['value']) ?? 200.0;
          if (s['key'] == 'base_rate_per_km') _baseRate = double.tryParse(s['value']) ?? 50.0;
        }
        _isLoading = false;
      });
    }
  }

  double _calculatePrice(double distance) {
    return distance * _baseRate * (_fuelPrice / 200.0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Logistics Dispatch'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _loadData),
        ],
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : _jobs.isEmpty
          ? _buildNoJobs(theme)
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _jobs.length,
              itemBuilder: (context, index) {
                final job = _jobs[index];
                final distance = job['distance_km']?.toDouble() ?? 10.0;
                final price = _calculatePrice(distance);

                return _buildJobCard(theme, job, distance, price);
              },
            ),
    );
  }

  Widget _buildNoJobs(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.local_shipping_outlined, size: 80, color: AppTheme.primary.withOpacity(0.2)),
          const SizedBox(height: 16),
          Text('No active transport requests', style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey)),
          const Text('Waiting for new listings...', style: TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildJobCard(ThemeData theme, dynamic job, double distance, double price) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                  child: Text('NEW REQUEST', style: TextStyle(color: AppTheme.primary, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
                Text('₦${price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.secondary)),
              ],
            ),
            const SizedBox(height: 16),
            Text(job['route'] ?? 'Unknown Route', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text('${distance.toStringAsFixed(1)} km away', style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48), side: BorderSide(color: Colors.grey[300]!)),
                    child: const Text('Decline', style: TextStyle(color: Colors.grey)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, minimumSize: const Size(0, 48)),
                    child: const Text('Accept Job'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

