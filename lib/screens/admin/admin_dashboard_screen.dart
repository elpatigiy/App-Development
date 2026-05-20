import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/admin_provider.dart';
import '../../components/admin_components.dart';
import '../../theme/app_theme.dart';
import 'package:intl/intl.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context);
    final currencyFormat = NumberFormat.currency(symbol: '₦', decimalDigits: 0);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const AdminModuleHeader(
            title: 'Overview',
            subtitle: 'Real-time platform performance & metrics',
          ),
          const SizedBox(height: 24),
          
          // KPI Grid
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth > 600;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: isDesktop ? 4 : 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.1,
                children: [
                  AdminKPICard(
                    title: 'TOTAL REVENUE',
                    value: currencyFormat.format(adminProvider.totalRevenue),
                    trend: '+12%',
                    isPositive: true,
                    icon: Icons.payments,
                    color: Colors.blue,
                  ),
                  AdminKPICard(
                    title: 'ACTIVE USERS',
                    value: adminProvider.activeUsers.toString(),
                    trend: '+5%',
                    isPositive: true,
                    icon: Icons.people,
                    color: AppTheme.primary,
                  ),
                  AdminKPICard(
                    title: 'PENDING LISTINGS',
                    value: adminProvider.pendingApprovals.toString(),
                    trend: '-2%',
                    isPositive: false,
                    icon: Icons.pending_actions,
                    color: Colors.orange,
                  ),
                  AdminKPICard(
                    title: 'DELIVERIES',
                    value: '42',
                    trend: '+18%',
                    isPositive: true,
                    icon: Icons.local_shipping,
                    color: Colors.purple,
                  ),
                ],
              );
            },
          ),
          
          const SizedBox(height: 32),
          
          // Revenue Chart
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Revenue Growth (Weekly)',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  height: 250,
                  child: LineChart(
                    LineChartData(
                      gridData: const FlGridData(show: false),
                      titlesData: const FlTitlesData(show: false),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: adminProvider.weeklyRevenue.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList(),
                          isCurved: true,
                          color: AppTheme.primary,
                          barWidth: 4,
                          isStrokeCapRound: true,
                          dotData: const FlDotData(show: false),
                          belowBarData: BarAreaData(
                            show: true,
                            color: AppTheme.primary.withOpacity(0.1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Recent Transactions Table
          Text(
            'Recent Transactions',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: DataTable(
              columnSpacing: 20,
              columns: const [
                DataColumn(label: Text('ID')),
                DataColumn(label: Text('COMMODITY')),
                DataColumn(label: Text('AMOUNT')),
                DataColumn(label: Text('STATUS')),
              ],
              rows: adminProvider.orders.take(3).map((order) {
                return DataRow(cells: [
                  DataCell(Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold))),
                  DataCell(Text(order.commodity)),
                  DataCell(Text(currencyFormat.format(order.amount))),
                  DataCell(AdminStatusBadge(status: order.status)),
                ]);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
