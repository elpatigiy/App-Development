import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin_provider.dart';
import '../../components/admin_components.dart';
import '../../theme/app_theme.dart';
import 'package:intl/intl.dart';

class AdminOrderManagementScreen extends StatelessWidget {
  const AdminOrderManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context);
    final currencyFormat = NumberFormat.currency(symbol: '₦', decimalDigits: 0);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Order & Transactions'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const AdminModuleHeader(
            title: 'Transactions',
            subtitle: 'Monitor payments, negotiations, and disputes',
          ),
          const SizedBox(height: 24),
          ...adminProvider.orders.map((order) {
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: order.status == 'disputed' ? Colors.red.withOpacity(0.3) : Colors.transparent,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
                      AdminStatusBadge(status: order.status),
                    ],
                  ),
                  const Divider(height: 32),
                  _buildRow('Buyer', order.buyer),
                  _buildRow('Seller', order.seller),
                  _buildRow('Commodity', order.commodity),
                  _buildRow('Total Amount', currencyFormat.format(order.amount), isBold: true),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      if (order.status == 'disputed')
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => adminProvider.updateOrderStatus(order.id, 'completed'),
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                            child: const Text('Resolve Dispute'),
                          ),
                        ),
                      if (order.status == 'pending')
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            child: const Text('View Details'),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.onSurfaceVariant, fontSize: 13)),
          Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: 13)),
        ],
      ),
    );
  }
}
