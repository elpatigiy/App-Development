import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../theme/animations.dart';
import '../providers/user_provider.dart';
import 'verification_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _toggleAuth() {
    setState(() {
      _isLogin = !_isLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userProvider = context.watch<UserProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(_isLogin ? 'Login to AgriTrade' : 'Create Account'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          FadeInUp(
            delayMs: 100,
            child: Text(
              _isLogin ? 'Welcome Back' : 'Join the Ecosystem',
              style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, color: AppTheme.primary),
            ),
          ),
          const SizedBox(height: 8),
          FadeInUp(
            delayMs: 200,
            child: Text(
              _isLogin ? 'Sign in to manage your commodities.' : 'Start trading and tracking with ease.',
              style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: 32),
          if (!_isLogin)
            FadeInUp(
              delayMs: 300,
              child: TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name / Company Name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
            ),
          if (!_isLogin) const SizedBox(height: 16),
          FadeInUp(
            delayMs: 400,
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
            delayMs: 500,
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
          const SizedBox(height: 32),
          FadeInUp(
            delayMs: 600,
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: userProvider.isLoading 
                  ? null 
                  : () async {
                    String? error;
                    if (_isLogin) {
                      error = await userProvider.loginWithEmail(
                        email: _emailController.text,
                        password: _passwordController.text,
                      );
                    } else {
                      error = await userProvider.signUp(
                        email: _emailController.text,
                        password: _passwordController.text,
                        name: _nameController.text,
                      );
                    }

                    if (error != null && mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(error), backgroundColor: Colors.red),
                      );
                    } else if (mounted) {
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
                  : Text(_isLogin ? 'Login' : 'Create Account'),
              ),
            ),
          ),
          const SizedBox(height: 24),
          FadeInUp(
            delayMs: 700,
            child: Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('OR CONTINUE WITH', style: theme.textTheme.labelSmall),
                ),
                const Expanded(child: Divider()),
              ],
            ),
          ),
          const SizedBox(height: 24),
          FadeInUp(
            delayMs: 800,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SocialButton(
                  icon: Icons.g_mobiledata, 
                  label: 'Google',
                  onTap: () => userProvider.startSocialAuth('google'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          FadeInUp(
            delayMs: 900,
            child: TextButton(
              onPressed: _toggleAuth,
              child: Text(_isLogin ? "Don't have an account? Register" : "Already have an account? Login"),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SocialButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: AppTheme.primary),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
