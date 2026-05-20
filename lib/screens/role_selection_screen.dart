import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../theme/animations.dart';
import '../providers/user_provider.dart';
import 'auth_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FadeInUp(
                delayMs: 100,
                child: Text(
                  'Welcome to AgriTrade',
                  style: theme.textTheme.displaySmall?.copyWith(color: AppTheme.secondary),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 12),
              FadeInUp(
                delayMs: 200,
                child: Text(
                  'Select your role to get started.',
                  style: theme.textTheme.bodyLarge?.copyWith(color: AppTheme.onSurfaceVariant),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 48),
              _buildRoleCard(context, 'Smallholder Farmer', 'Sell crops & manage inventory.', UserRole.farmer, theme, 300),
              const SizedBox(height: 16),
              _buildRoleCard(context, 'Processor / Exporter', 'Buy commodities & negotiate.', UserRole.buyer, theme, 400),
              const SizedBox(height: 16),
              _buildRoleCard(context, 'Logistics Driver', 'Transport goods securely.', UserRole.driver, theme, 500),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(BuildContext context, String title, String subtitle, UserRole role, ThemeData theme, int delay) {
    return FadeInUp(
      delayMs: delay,
      child: InkWell(
        onTap: () {
          context.read<UserProvider>().setRole(role);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AuthScreen()),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.outlineVariant, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }
}
