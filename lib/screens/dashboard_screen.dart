import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../components/cart_action.dart';
import '../providers/user_provider.dart';
import 'dart:io';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late GoogleMapController mapController;

  final LatLng _center = const LatLng(9.0820, 8.6753); // Center of Nigeria

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userProvider = context.watch<UserProvider>();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AgriCommodityConnect',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
        actions: const [
          CartAction(),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildGreetings(theme, userProvider),
          const SizedBox(height: 24),
          if (userProvider.selectedRole == UserRole.buyer) _buildMarketStatus(theme),
          if (userProvider.selectedRole == UserRole.buyer) const SizedBox(height: 24),
          if (userProvider.selectedRole == UserRole.farmer) _buildMyListings(theme, userProvider.selectedRole),
          if (userProvider.selectedRole == UserRole.farmer) const SizedBox(height: 24),
          if (userProvider.selectedRole == UserRole.driver) _buildAvailableGoods(theme),
          if (userProvider.selectedRole == UserRole.driver) const SizedBox(height: 24),
          _buildNearestCenter(theme),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildGreetings(ThemeData theme, UserProvider userProvider) {
    final profileImageUrl = userProvider.profilePictureUrl;
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Harvest Greetings,', style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
              Text(userProvider.fullName, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, color: AppTheme.primary)),
            ],
          ),
        ),
        Stack(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: profileImageUrl.startsWith('http') 
                  ? NetworkImage(profileImageUrl) as ImageProvider
                  : FileImage(File(profileImageUrl)),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: const Icon(Icons.settings, color: AppTheme.secondary, size: 16),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMarketStatus(ThemeData theme) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Market Status', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFC8E6C9),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text('LIVE UPDATES', style: TextStyle(color: AppTheme.primary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildStatusCard('MAIZE', '₦245', '+4%', true, Icons.apps, theme)),
            const SizedBox(width: 12),
            Expanded(child: _buildStatusCard('COCOA', '₦3,120', '-1%', false, Icons.eco, theme)),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusCard(String title, String price, String change, bool isPositive, IconData icon, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: AppTheme.primary, size: 20),
              ),
              Row(
                children: [
                  Icon(isPositive ? Icons.trending_up : Icons.trending_down, color: isPositive ? Colors.green : Colors.red, size: 12),
                  Text(change, style: TextStyle(color: isPositive ? Colors.green : Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(title, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(price, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              Text(' /MT', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant, fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMyListings(ThemeData theme, UserRole? role) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('My Listings', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            Row(
              children: [
                Text('View all', style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
                const Icon(Icons.arrow_forward, size: 16),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('ACTIVE LISTING', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
                      ),
                      const SizedBox(height: 12),
                      Text('Premium Maize', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Stored at Silo 04, Central\nCoast', style: theme.textTheme.labelMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text('500', style: theme.textTheme.headlineMedium?.copyWith(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                          Text('MT', style: theme.textTheme.labelMedium?.copyWith(color: AppTheme.primary)),
                        ],
                      ),
                      Text('12\nProposals', textAlign: TextAlign.right, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.secondary, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  SizedBox(
                    width: 70,
                    height: 24,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                          child: CircleAvatar(radius: 12, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100')),
                        ),
                        Positioned(
                          left: 16,
                          child: CircleAvatar(radius: 12, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100')),
                        ),
                        Positioned(
                          left: 32,
                          child: CircleAvatar(radius: 12, backgroundColor: AppTheme.primary, child: Text('+10', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold))),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('Active Negotiations', style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAvailableGoods(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Available for Transport', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.inventory_2, color: AppTheme.primary),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Batch #TR-402 (Cocoa)', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                    Text('Pickup: Central Silo 02', style: theme.textTheme.labelMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
                  ],
                ),
              ),
              Text('2.5 MT', style: theme.textTheme.titleMedium?.copyWith(color: AppTheme.primary, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNearestCenter(ThemeData theme) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Nearest Center', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            Row(
              children: [
                const Icon(Icons.navigation, size: 12),
                const SizedBox(width: 4),
                Text('4.2 km', style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.outlineVariant),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              color: AppTheme.surfaceContainerHighest,
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.map_outlined, color: AppTheme.primary, size: 48),
                    SizedBox(height: 8),
                    Text('Map Preview Disabled', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('(API Key Required for Live Map)', style: TextStyle(fontSize: 10)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
