import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cart = context.read<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
      ),
      body: _currentStep == 0 ? _buildForm(theme) : _buildSuccess(theme),
    );
  }

  Widget _buildForm(ThemeData theme) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildSectionTitle('Delivery Details', theme),
        const SizedBox(height: 16),
        _buildTextField('FULL NAME', 'e.g. John Doe'),
        const SizedBox(height: 16),
        _buildTextField('DELIVERY ADDRESS', 'e.g. 123 Farm Road'),
        const SizedBox(height: 16),
        _buildTextField('PHONE NUMBER', '+234 ...'),
        const SizedBox(height: 32),
        _buildSectionTitle('Payment Method', theme),
        const SizedBox(height: 16),
        _buildPaymentOption('Bank Transfer', true),
        const SizedBox(height: 8),
        _buildPaymentOption('Mobile Money', false),
        const SizedBox(height: 8),
        _buildPaymentOption('Escrow Account', false),
        const SizedBox(height: 48),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _currentStep = 1;
            });
            context.read<CartProvider>().clearCart();
            Future.delayed(const Duration(seconds: 3), () {
              if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primary,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Place Order', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, ThemeData theme) {
    return Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant),
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: AppTheme.surfaceContainerLow,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOption(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryContainer : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSelected ? AppTheme.primary : AppTheme.outlineVariant),
      ),
      child: Row(
        children: [
          Radio(value: isSelected, groupValue: true, onChanged: (_) {}, activeColor: AppTheme.primary),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSuccess(ThemeData theme) {
    return Center(
      child: TweenAnimationBuilder(
        duration: const Duration(milliseconds: 600),
        tween: Tween<double>(begin: 0, end: 1),
        builder: (context, double value, child) {
          return Opacity(
            opacity: value,
            child: Transform.scale(
              scale: value,
              child: child,
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, size: 100, color: AppTheme.primary),
            const SizedBox(height: 24),
            Text('Order Confirmed!', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Your order has been placed successfully. You will be redirected to the home screen shortly.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppTheme.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
