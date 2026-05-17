import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../constants/colors.dart';
import '../../constants/typography.dart';
import '../../widgets/app_input.dart';
import '../../widgets/gradient_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleSend() async {
    if (_emailCtrl.text.trim().isEmpty) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _loading = false);
      context.go('/auth/reset-link-sent');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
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
              const SizedBox(height: 24),
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: const Icon(Icons.lock_open_outlined,
                      color: Colors.white, size: 32),
                ),
              ),
              const SizedBox(height: 24),
              Text('Forgot Password?', style: AppText.h1),
              const SizedBox(height: 8),
              Text(
                "Enter your email address and we'll send you a link to reset your password.",
                style: AppText.subtitle,
              ),
              const SizedBox(height: 24),
              AppInput(
                label: 'Email Address',
                placeholder: 'you@example.com',
                prefixIcon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
                controller: _emailCtrl,
              ),
              const SizedBox(height: 24),
              GradientButton(
                label: 'Send Reset Link',
                onPressed: _emailCtrl.text.trim().isEmpty ? null : _handleSend,
                isLoading: _loading,
              ),
              const SizedBox(height: 16),
              Center(
                child: GestureDetector(
                  onTap: () => context.canPop()
                      ? context.pop()
                      : context.go('/auth/login'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.arrow_back,
                          size: 14, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Text('Back to Login', style: AppText.link),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Reset Link Sent ─────────────────────────────────────────────────────────

class ResetLinkSentScreen extends StatefulWidget {
  const ResetLinkSentScreen({super.key});

  @override
  State<ResetLinkSentScreen> createState() => _ResetLinkSentScreenState();
}

class _ResetLinkSentScreenState extends State<ResetLinkSentScreen> {
  bool _resending = false;

  Future<void> _handleResend() async {
    setState(() => _resending = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() => _resending = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      colors: [Color(0xFFEEF7F0), Color(0xFFD4EBDA)]),
                  borderRadius: BorderRadius.circular(60),
                ),
                child: const Icon(Icons.mail,
                    size: 56, color: AppColors.primary),
              ),
              const SizedBox(height: 24),
              Text('Check Your Email',
                  style: AppText.h1, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              Text(
                "We've sent a password reset link to your email address. Please check your inbox.",
                textAlign: TextAlign.center,
                style: AppText.subtitle,
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.backgroundSecondary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Column(
                  children: [
                    _TipRow('Check your spam/junk folder'),
                    SizedBox(height: 10),
                    _TipRow('Link expires in 24 hours'),
                  ],
                ),
              ),
              const Spacer(),
              GradientButton(
                label: 'Back to Login',
                onPressed: () => context.go('/auth/login'),
              ),
              const SizedBox(height: 16),
              _resending
                  ? const SizedBox(
                      height: 44,
                      child: Center(
                        child: SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                                color: AppColors.primary, strokeWidth: 2.5)),
                      ))
                  : TextButton(
                      onPressed: _handleResend,
                      child: Text('Resend Link', style: AppText.link),
                    ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _TipRow extends StatelessWidget {
  final String text;
  const _TipRow(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.check_circle, size: 16, color: AppColors.success),
        const SizedBox(width: 10),
        Text(text, style: AppText.body),
      ],
    );
  }
}

// ─── Reset Password ───────────────────────────────────────────────────────────

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _loading = false;
  String _error = '';

  @override
  void dispose() {
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleReset() async {
    if (_newCtrl.text.isEmpty || _confirmCtrl.text.isEmpty) {
      setState(() => _error = 'Please fill in all fields');
      return;
    }
    if (_newCtrl.text != _confirmCtrl.text) {
      setState(() => _error = "Passwords don't match");
      return;
    }
    if (_newCtrl.text.length < 6) {
      setState(() => _error = 'Password must be at least 6 characters');
      return;
    }
    setState(() { _loading = true; _error = ''; });
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _loading = false);
      context.go('/auth/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => context.canPop()
                    ? context.pop()
                    : context.go('/auth/forgot-password'),
                padding: EdgeInsets.zero,
              ),
              const SizedBox(height: 24),
              Text('Reset Password', style: AppText.h1),
              const SizedBox(height: 8),
              Text('Create a strong new password for your account.',
                  style: AppText.subtitle),
              const SizedBox(height: 32),
              if (_error.isNotEmpty) ...[
                ErrorBanner(message: _error),
                const SizedBox(height: 14),
              ],
              AppInput(
                label: 'New Password',
                placeholder: 'Create new password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                controller: _newCtrl,
              ),
              const SizedBox(height: 14),
              AppInput(
                label: 'Confirm Password',
                placeholder: 'Repeat new password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                controller: _confirmCtrl,
              ),
              const SizedBox(height: 24),
              GradientButton(
                label: 'Reset Password',
                onPressed: _handleReset,
                isLoading: _loading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
