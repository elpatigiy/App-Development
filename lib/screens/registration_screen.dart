import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../theme/animations.dart';
import '../providers/user_provider.dart';
import 'login_screen.dart';
import 'verification_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _addressController = TextEditingController();
  final _commoditiesController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _addressController.dispose();
    _commoditiesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userProvider = context.watch<UserProvider>();
    final role = userProvider.selectedRole;
    
    String title = 'Setup Account';
    String dynamicField = 'Business Address';
    
    if (role == UserRole.farmer) {
      dynamicField = 'Farm Location (Geo-tag)';
    } else if (role == UserRole.driver) {
      dynamicField = 'Vehicle License Plate';
    }

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          FadeInUp(
            delayMs: 100,
            child: TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name / Company Name',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FadeInUp(
            delayMs: 150,
            child: TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
          ),
          const SizedBox(height: 16),
          FadeInUp(
            delayMs: 200,
            child: TextField(
              controller: _passwordController,
              obscureText: !_isPasswordVisible,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FadeInUp(
            delayMs: 250,
            child: TextField(
              controller: _addressController,
              decoration: InputDecoration(
                labelText: dynamicField,
                prefixIcon: const Icon(Icons.location_on_outlined),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FadeInUp(
            delayMs: 300,
            child: TextField(
              controller: _commoditiesController,
              decoration: const InputDecoration(
                labelText: 'Primary Commodities (e.g. Maize, Cocoa)',
                prefixIcon: Icon(Icons.shopping_basket_outlined),
              ),
            ),
          ),
          const SizedBox(height: 32),
          FadeInUp(
            delayMs: 350,
            child: Text('Subscription Tier', style: theme.textTheme.titleMedium),
          ),
          const SizedBox(height: 16),
          FadeInUp(
            delayMs: 400,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLow,
                border: Border.all(color: AppTheme.primary, width: 1.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Premium Monthly', style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700)),
                  Text('₦15/mo', style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.primary, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 48),
          FadeInUp(
            delayMs: 500,
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: userProvider.isLoading 
                  ? null 
                  : () async {
                    final error = await context.read<UserProvider>().signUp(
                      email: _emailController.text,
                      password: _passwordController.text,
                      name: _nameController.text,
                    );

                    if (error != null && mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(error), backgroundColor: Colors.red),
                      );
                    } else if (mounted) {
                      // Profile data update for registration
                      final commodities = _commoditiesController.text
                          .split(',')
                          .map((e) => e.trim())
                          .where((e) => e.isNotEmpty)
                          .toList();

                      await context.read<UserProvider>().updateProfile(
                        newFullName: _nameController.text,
                        newBusinessAddress: _addressController.text,
                        newLocation: _addressController.text,
                        newCommodities: commodities,
                      );
                      
                      if (userProvider.needsVerification) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const VerificationScreen()),
                        );
                      } else {
                        Navigator.pop(context);
                      }
                    }
                  },
                child: userProvider.isLoading 
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Text('Complete Registration'),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FadeInUp(
            delayMs: 600,
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              child: const Text('Already have an account? Login'),
            ),
          ),
        ],
      ),
    );
  }
}
