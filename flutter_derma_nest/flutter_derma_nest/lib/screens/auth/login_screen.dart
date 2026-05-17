import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../constants/typography.dart';
import '../../context/auth_provider.dart';
import '../../services/api_client.dart';
import '../../widgets/app_input.dart';
import '../../widgets/gradient_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _loading = false;
  String _error = '';

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_emailCtrl.text.trim().isEmpty || _passwordCtrl.text.trim().isEmpty) {
      setState(() => _error = 'Please fill in all fields');
      return;
    }
    setState(() { _loading = true; _error = ''; });
    try {
      await context.read<AuthProvider>().login(
            _emailCtrl.text.trim(),
            _passwordCtrl.text,
          );
      if (mounted) context.go('/app/start-assessment');
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } catch (_) {
      setState(() => _error = 'Login failed. Check your connection and try again.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              // Logo
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(32),
                      ),
                      child: const Icon(Icons.eco,
                          color: Colors.white, size: 28),
                    ),
                    const SizedBox(height: 16),
                    Text('Welcome Back', style: AppText.h1),
                    const SizedBox(height: 6),
                    Text('Sign in to your DermaNest account',
                        style: AppText.subtitle),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Form
              if (_error.isNotEmpty) ...[
                ErrorBanner(message: _error),
                const SizedBox(height: 16),
              ],
              AppInput(
                label: 'Email Address',
                placeholder: 'you@example.com',
                prefixIcon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
                controller: _emailCtrl,
              ),
              const SizedBox(height: 14),
              AppInput(
                label: 'Password',
                placeholder: 'Your password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                controller: _passwordCtrl,
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => context.go('/auth/forgot-password'),
                  child: Text('Forgot Password?', style: AppText.link),
                ),
              ),
              const SizedBox(height: 20),
              GradientButton(
                label: 'Sign In',
                onPressed: _handleLogin,
                isLoading: _loading,
              ),
              const SizedBox(height: 24),
              _Divider(),
              const SizedBox(height: 16),
              _SocialRow(),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? ", style: AppText.subtitle),
                  GestureDetector(
                    onTap: () => context.go('/auth/register'),
                    child: Text('Sign Up', style: AppText.link),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('or continue with', style: AppText.small),
        ),
        const Expanded(child: Divider(color: AppColors.border)),
      ],
    );
  }
}

class _SocialRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        _SocialBtn(icon: Icons.g_mobiledata, label: 'Google'),
        SizedBox(width: 12),
        _SocialBtn(icon: Icons.facebook, label: 'Facebook'),
      ],
    );
  }
}

class _SocialBtn extends StatelessWidget {
  final IconData icon;
  final String label;

  const _SocialBtn({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.backgroundCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.text, size: 22),
            const SizedBox(width: 8),
            Text(label, style: AppText.bodySemiBold),
          ],
        ),
      ),
    );
  }
}
