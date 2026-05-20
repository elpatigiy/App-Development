import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/user_provider.dart';
import 'edit_profile_screen.dart';
import 'permission_settings_screen.dart';
import 'dart:io';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
        actions: const [],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        children: [
          _buildProfileHeader(context, theme, userProvider),
          const SizedBox(height: 16),
          _buildBusinessDetails(theme, userProvider),
          const SizedBox(height: 16),
          _buildPremiumPlanCard(theme),
          const SizedBox(height: 24),
          _buildSecuritySettings(context, theme, userProvider),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, ThemeData theme, UserProvider userProvider) {
    final profileImageUrl = userProvider.profilePictureUrl;
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: profileImageUrl.startsWith('http') 
                        ? NetworkImage(profileImageUrl) as ImageProvider
                        : FileImage(File(profileImageUrl)),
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
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.verified_user, color: AppTheme.primary, size: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(userProvider.fullName, style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE5F5CC), // Light yellow-green
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Verified ${userProvider.selectedRole.toString().split('.').last.toUpperCase()}',
              style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.primary, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 12),
          Text('Farmer & Agricultural Seller', style: theme.textTheme.bodyMedium),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: AppTheme.onSurfaceVariant),
                    const SizedBox(width: 4),
                    Text(userProvider.location, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.calendar_today, size: 14, color: AppTheme.onSurfaceVariant),
                const SizedBox(width: 4),
                Text('Joined ${userProvider.joinedDate}', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditProfileScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
            ),
            child: const Text('Edit Profile'),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () {},
            child: Text('View Public Page', style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildBusinessDetails(ThemeData theme, UserProvider userProvider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.storefront, color: AppTheme.primary),
              const SizedBox(width: 8),
              Text('Business Details', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          _buildDetailLabel(userProvider.selectedRole == UserRole.farmer ? 'FARM LOCATION' : 'BUSINESS ADDRESS', theme),
          Text(userProvider.businessAddress, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(userProvider.location, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant)),
          const SizedBox(height: 20),
          _buildDetailLabel('PRIMARY COMMODITIES', theme),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: userProvider.primaryCommodities.map((c) => _buildCommodityChip(c, Icons.eco)).toList(),
          ),
          const SizedBox(height: 20),
          _buildDetailLabel('STORAGE CAPACITY', theme),
          Text('500 Metric Tons', style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: 0.7,
                  backgroundColor: AppTheme.outlineVariant,
                  color: AppTheme.primary,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 12),
              Text('70%', style: theme.textTheme.labelSmall),
            ],
          ),
          const SizedBox(height: 20),
          _buildDetailLabel('VERIFICATION STATUS', theme),
          Row(
            children: [
              const Icon(Icons.check_circle, color: AppTheme.primary, size: 18),
              const SizedBox(width: 8),
              Text('Fully Audited 2023', style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailLabel(String label, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant, fontSize: 10, letterSpacing: 1),
      ),
    );
  }

  Widget _buildCommodityChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppTheme.primary),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.primary, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildPremiumPlanCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFEBEBE5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE2CFA4),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.workspace_premium, color: Color(0xFF8B4513)),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text('Premium Harvest\nPlan', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, height: 1.2)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.secondary,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('ACTIVE', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Your subscription includes real-time logistics tracking, unlimited market reports, and zero commission on first 10 trades.',
            style: theme.textTheme.bodySmall?.copyWith(color: AppTheme.onSurfaceVariant, height: 1.5),
          ),
          const SizedBox(height: 16),
          Text('Next renewal: November 14, 2024', style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.primary,
              minimumSize: const Size(double.infinity, 48),
            ),
            child: const Text('Manage Plan'),
          ),
        ],
      ),
    );
  }

  Widget _buildSecuritySettings(BuildContext context, ThemeData theme, UserProvider userProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0, bottom: 12),
          child: Text('Security & Settings', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
            ],
          ),
          child: Column(
            children: [
              _buildSettingsTile(Icons.privacy_tip_outlined, 'Privacy Settings', theme, null),
              const Divider(height: 1, indent: 16, endIndent: 16),
              _buildSettingsTile(Icons.notifications_none, 'Market Alerts', theme, () {
                userProvider.setNavigationIndex(0);
              }),
              const Divider(height: 1, indent: 16, endIndent: 16),
              _buildSettingsTile(Icons.security, 'App Permissions', theme, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PermissionSettingsScreen()),
                );
              }),
              const Divider(height: 1, indent: 16, endIndent: 16),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: Text('Sign Out', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.red)),
                onTap: () {
                  userProvider.logout();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, ThemeData theme, VoidCallback? onTap) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.onSurfaceVariant),
      title: Text(title, style: theme.textTheme.bodyMedium),
      trailing: const Icon(Icons.chevron_right, color: AppTheme.onSurfaceVariant, size: 20),
      onTap: onTap,
    );
  }
}
