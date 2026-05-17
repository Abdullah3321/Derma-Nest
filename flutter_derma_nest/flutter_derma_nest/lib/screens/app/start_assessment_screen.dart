import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../constants/typography.dart';
import '../../context/auth_provider.dart';
import '../../widgets/gradient_button.dart';

class StartAssessmentScreen extends StatelessWidget {
  const StartAssessmentScreen({super.key});

  static const _features = [
    _Feature(Icons.camera_alt_outlined, 'Skin Analysis',
        'AI identifies your skin type & concerns'),
    _Feature(Icons.science_outlined, 'Smart Ingredients',
        'Personalized ingredient recommendations'),
    _Feature(Icons.calendar_today_outlined, 'Daily Routine',
        'Custom morning & evening routines'),
    _Feature(Icons.people_outline, 'Expert Advice',
        'Connect with certified dermatologists'),
  ];

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.lightGreen),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 16),
                // Top bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            'Hello, ${user?.fullName.split(' ').first ?? 'there'} 👋',
                            style: AppText.h2),
                        Text("Let's analyze your skin",
                            style: AppText.subtitle),
                      ],
                    ),
                    IconButton(
                      onPressed: () =>
                          context.read<AuthProvider>().logout().then(
                                (_) => context.go('/'),
                              ),
                      icon: const Icon(Icons.logout_outlined,
                          color: AppColors.textSecondary),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.backgroundSecondary,
                        shape: const CircleBorder(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Hero card
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    children: [
                      const Icon(Icons.auto_awesome,
                          size: 48, color: Colors.white),
                      const SizedBox(height: 12),
                      Text('AI Skin Assessment',
                          style: AppText.h2.copyWith(color: Colors.white),
                          textAlign: TextAlign.center),
                      const SizedBox(height: 8),
                      Text(
                        'Get personalized skincare recommendations powered by advanced AI analysis',
                        textAlign: TextAlign.center,
                        style: AppText.subtitle.copyWith(
                            color: Colors.white.withOpacity(0.85)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Features grid
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.3,
                    physics: const NeverScrollableScrollPhysics(),
                    children: _features
                        .map((f) => _FeatureCard(feature: f))
                        .toList(),
                  ),
                ),

                const SizedBox(height: 16),
                GradientButton(
                  label: 'Start Assessment',
                  icon: Icons.auto_awesome,
                  onPressed: () => context.go('/app/skin-questions'),
                ),
                const SizedBox(height: 8),
                Text('Assessment takes less than 30 seconds',
                    style: AppText.small, textAlign: TextAlign.center),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Feature {
  final IconData icon;
  final String title;
  final String desc;

  const _Feature(this.icon, this.title, this.desc);
}

class _FeatureCard extends StatelessWidget {
  final _Feature feature;

  const _FeatureCard({required this.feature});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppColors.cardDecoration,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFEEF7F0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(feature.icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(height: 8),
          Text(feature.title, style: AppText.bodySemiBold),
          const SizedBox(height: 4),
          Text(feature.desc,
              style: AppText.small, maxLines: 2, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
