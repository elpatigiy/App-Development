import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MarketIntelligenceScreen extends StatelessWidget {
  const MarketIntelligenceScreen({super.key});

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
          _buildHero(theme),
          const SizedBox(height: 16),
          _buildAccountStatus(theme),
          const SizedBox(height: 24),
          _buildMarketTrends(theme),
          const SizedBox(height: 24),
          _buildIntelligenceFeed(theme),
          const SizedBox(height: 24),
          _buildCenterComparison(theme),
          const SizedBox(height: 24),
          _buildWarehouseStocks(theme),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildHero(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1625246333195-78d9c38ad449?w=600'),
          fit: BoxFit.cover,
          opacity: 0.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.secondary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('PREMIUM INTELLIGENCE', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
          ),
          const SizedBox(height: 16),
          Text('Harvesting Insight\nBeyond the Surface.', style: theme.textTheme.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(
            'Exclusive access to satellite forecasting, global logistics fluctuations, and deep-liquidity trade data.',
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8B4513),
              foregroundColor: Colors.white,
            ),
            child: const Text('View Market Reports'),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountStatus(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ACCOUNT STATUS', style: theme.textTheme.labelSmall?.copyWith(color: const Color(0xFF8B4513), fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('14', style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              Text('Days remaining', style: theme.textTheme.labelMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: 0.5,
            backgroundColor: AppTheme.outlineVariant,
            color: AppTheme.secondary,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text('Renew Subscription', style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(width: 4),
              const Icon(Icons.arrow_forward, size: 16),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMarketTrends(ThemeData theme) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Market Trends', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: AppTheme.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
              child: Text('Last 6 Months', style: theme.textTheme.labelSmall),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildTrendCard('Maize', 'White Maize (NG Standard)', '+12%', true, '₦214.50', [0.4, 0.3, 0.5, 0.45, 0.6, 0.8], theme),
        const SizedBox(height: 12),
        _buildTrendCard('Cocoa', 'West African Grade 1', '-1.4%', false, '₦3,840.12', [0.7, 0.65, 0.6, 0.5, 0.45, 0.4], theme),
        const SizedBox(height: 12),
        _buildTrendCard('Soybeans', 'Non-GMO Hull', '-0.5%', false, '₦412.80', [0.5, 0.5, 0.55, 0.55, 0.5, 0.45], theme),
      ],
    );
  }

  Widget _buildTrendCard(String title, String subtitle, String change, bool isPositive, String price, List<double> heights, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold)),
                  Text(subtitle, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isPositive ? Colors.green.shade50 : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    Icon(isPositive ? Icons.trending_up : Icons.trending_down, size: 12, color: isPositive ? Colors.green : Colors.red),
                    const SizedBox(width: 4),
                    Text(change, style: TextStyle(color: isPositive ? Colors.green : Colors.red, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(6, (index) {
              final isLast = index == 5;
              return Container(
                width: 40,
                height: 60 * heights[index],
                decoration: BoxDecoration(
                  color: isLast ? AppTheme.primary : AppTheme.surfaceContainerHighest,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(price, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              Text('PER METRIC TON', style: theme.textTheme.labelSmall?.copyWith(fontSize: 8, color: AppTheme.onSurfaceVariant, letterSpacing: 1)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIntelligenceFeed(ThemeData theme) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Intelligence Feed', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            Text('View All', style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 16),
        _buildFeedItem(
          'WEATHER IMPACT',
          'El Niño patterns threaten harvest yields in South-East Asia hubs.',
          'Expected 15% decrease in export capacity for palm and cocoa by Q4.',
          'https://images.unsplash.com/photo-1544465544-1b71aee9dfa3?w=200',
          theme,
        ),
        const SizedBox(height: 16),
        _buildFeedItem(
          'GLOBAL TRADE',
          'Panama Canal congestion drives up logistics surcharges for grain transit.',
          'Dealers reporting a ₦4.50 increase per ton for transatlantic routes.',
          'https://images.unsplash.com/photo-1494412519320-aa613dfb7738?w=200',
          theme,
        ),
      ],
    );
  }

  Widget _buildFeedItem(String tag, String title, String subtitle, String imageUrl, ThemeData theme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 80,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tag, style: theme.textTheme.labelSmall?.copyWith(color: const Color(0xFF8B4513), fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 1)),
              const SizedBox(height: 4),
              Text(title, style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitle, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant, fontSize: 10)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCenterComparison(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.compare_arrows, color: const Color(0xFF8B4513), size: 16),
              const SizedBox(width: 8),
              Text('Center Comparison', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          Text('SELECT COMMODITY', style: theme.textTheme.labelSmall?.copyWith(fontSize: 9, letterSpacing: 1, color: AppTheme.onSurfaceVariant)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('White Maize', style: TextStyle(fontWeight: FontWeight.bold)),
                Icon(Icons.keyboard_arrow_down, size: 16),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildComparisonRow('Lagos Hub', 'SPOT FREIGHT: ₦12.40', '₦214', 'OPTIMAL BUY', const Color(0xFFC8E6C9), theme),
          const SizedBox(height: 8),
          _buildComparisonRow('Apapa Port', 'SPOT FREIGHT: ₦8.20', '₦228', '+6.5% VAR', AppTheme.surfaceContainerHighest, theme),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              minimumSize: const Size(double.infinity, 48),
            ),
            child: const Text('Analyze Arbitrage Opportunity'),
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonRow(String location, String subtitle, String price, String badge, Color iconColor, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: iconColor, shape: BoxShape.circle),
            child: const Icon(Icons.location_on, size: 16, color: AppTheme.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(location, style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
                Text(subtitle, style: theme.textTheme.labelSmall?.copyWith(fontSize: 9, color: AppTheme.onSurfaceVariant)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(price, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              Text(badge, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.primary, fontSize: 8, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWarehouseStocks(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Warehouse Stocks', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildStockChip('All Commodities', true),
            const SizedBox(width: 8),
            _buildStockChip('East Region', false),
            const SizedBox(width: 8),
            _buildStockChip('West Region', false),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(flex: 3, child: Text('STORAGE\nFACILITY', style: theme.textTheme.labelSmall?.copyWith(fontSize: 8, letterSpacing: 1, fontWeight: FontWeight.bold))),
            Expanded(flex: 3, child: Text('COMMODITY', style: theme.textTheme.labelSmall?.copyWith(fontSize: 8, letterSpacing: 1, fontWeight: FontWeight.bold))),
            Expanded(flex: 2, child: Text('CURRENT\nVOL', style: theme.textTheme.labelSmall?.copyWith(fontSize: 8, letterSpacing: 1, fontWeight: FontWeight.bold))),
            Expanded(flex: 3, child: Text('UTILIZATION', textAlign: TextAlign.right, style: theme.textTheme.labelSmall?.copyWith(fontSize: 8, letterSpacing: 1, fontWeight: FontWeight.bold))),
          ],
        ),
        const SizedBox(height: 16),
        _buildStockRow('Greenfield\nSilo A1', 'Maize (White)', '4,200 MT', 0.8, theme),
        const SizedBox(height: 12),
        const Divider(),
        const SizedBox(height: 12),
        _buildStockRow('Riverside\nDepot', 'Soybeans', '1,850 MT', 0.4, theme),
        const SizedBox(height: 12),
        const Divider(),
        const SizedBox(height: 12),
        _buildStockRow('Highland\nCo-op', 'Cocoa', '540 MT', 0.15, theme),
      ],
    );
  }

  Widget _buildStockChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFF5E6CC) : AppTheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isSelected ? const Color(0xFF8B4513) : AppTheme.onSurfaceVariant)),
    );
  }

  Widget _buildStockRow(String facility, String commodity, String volume, double utilization, ThemeData theme) {
    return Row(
      children: [
        Expanded(flex: 3, child: Text(facility, style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold, fontSize: 10))),
        Expanded(flex: 3, child: Text(commodity, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant, fontSize: 10))),
        Expanded(flex: 2, child: Text(volume, style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold, fontSize: 10))),
        Expanded(
          flex: 3,
          child: LinearProgressIndicator(
            value: utilization,
            backgroundColor: AppTheme.surfaceContainerHighest,
            color: utilization > 0.7 ? Colors.black : (utilization > 0.3 ? const Color(0xFF8B4513) : Colors.red),
            minHeight: 4,
          ),
        ),
      ],
    );
  }
}
