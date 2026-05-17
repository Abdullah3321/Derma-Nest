import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../constants/typography.dart';
import '../../context/auth_provider.dart';
import '../../services/api_client.dart';
import '../../widgets/app_input.dart';
import '../../widgets/gradient_button.dart';



class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _loading = false;
  String _error = '';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (_nameCtrl.text.trim().isEmpty ||
        _emailCtrl.text.trim().isEmpty ||
        _passwordCtrl.text.isEmpty) {
      setState(() => _error = 'Please fill in all fields');
      return;
    }
    if (_passwordCtrl.text != _confirmCtrl.text) {
      setState(() => _error = "Passwords don't match");
      return;
    }
    if (_passwordCtrl.text.length < 6) {
      setState(() => _error = 'Password must be at least 6 characters');
      return;
    }
    setState(() { _loading = true; _error = ''; });
    try {
      await context.read<AuthProvider>().register(
            _nameCtrl.text.trim(),
            _emailCtrl.text.trim(),
            _passwordCtrl.text,
          );
      if (mounted) context.go('/app/start-assessment');
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } catch (_) {
      setState(() => _error = 'Registration failed. Check your connection and try again.');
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
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => context.canPop()
                    ? context.pop()
                    : context.go('/auth/login'),
                padding: EdgeInsets.zero,
              ),
              const SizedBox(height: 16),
              Text('Create Account', style: AppText.h1),
              const SizedBox(height: 6),
              Text('Start your personalized skincare journey',
                  style: AppText.subtitle),
              const SizedBox(height: 32),

              if (_error.isNotEmpty) ...[
                ErrorBanner(message: _error),
                const SizedBox(height: 14),
              ],

              AppInput(
                label: 'Full Name',
                placeholder: 'Jane Doe',
                prefixIcon: Icons.person_outline,
                capitalization: TextCapitalization.words,
                controller: _nameCtrl,
              ),
              const SizedBox(height: 14),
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
                placeholder: 'Create a password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                controller: _passwordCtrl,
              ),
              const SizedBox(height: 14),
              AppInput(
                label: 'Confirm Password',
                placeholder: 'Repeat password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                controller: _confirmCtrl,
              ),
              const SizedBox(height: 24),
              GradientButton(
                label: 'Create Account',
                onPressed: _handleRegister,
                isLoading: _loading,
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Already have an account? ', style: AppText.subtitle),
                  GestureDetector(
                    onTap: () => context.go('/auth/login'),
                    child: Text('Sign In', style: AppText.link),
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
