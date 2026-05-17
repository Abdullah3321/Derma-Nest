import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../constants/typography.dart';
import '../../context/skin_provider.dart';
import '../../widgets/gradient_button.dart';

class SkinResultScreen extends StatelessWidget {
  const SkinResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final analysis = context.watch<SkinProvider>().skinAnalysis;

    if (analysis == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Your Skin Profile',
                          style: AppText.h2.copyWith(color: Colors.white)),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('New',
                            style: AppText.small
                                .copyWith(color: Colors.white)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.face_retouching_natural,
                            color: Colors.white, size: 36),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Skin Type',
                              style: AppText.small
                                  .copyWith(color: Colors.white.withOpacity(0.7))),
                          Text(analysis.skinType,
                              style: AppText.h2.copyWith(color: Colors.white)),
                          Text(
                              'Sensitivity: ${analysis.sensitivityLevel}',
                              style: AppText.small
                                  .copyWith(color: Colors.white.withOpacity(0.8))),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Concerns
                    const _SectionTitle('Skin Concerns'),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: analysis.concerns
                          .map((c) => _Tag(c, Colors.orange.shade100,
                              Colors.orange.shade700))
                          .toList(),
                    ),
                    const SizedBox(height: 20),

                    // Recommended
                    const _SectionTitle('Recommended Ingredients'),
                    const SizedBox(height: 10),
                    ...analysis.recommendedIngredients.map(
                      (i) => _IngredientRow(
                        i,
                        Icons.check_circle,
                        AppColors.success,
                        const Color(0xFFECFDF5),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Avoid
                    const _SectionTitle('Ingredients to Avoid'),
                    const SizedBox(height: 10),
                    ...analysis.ingredientsToAvoid.map(
                      (i) => _IngredientRow(
                        i,
                        Icons.cancel,
                        AppColors.error,
                        const Color(0xFFFEF2F2),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // CTAs
                    GradientButton(
                      label: 'View Daily Routine',
                      icon: Icons.calendar_today_outlined,
                      onPressed: () => context.go('/app/daily-routine'),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlineButton(
                            label: 'Consult Doctor',
                            icon: Icons.people_outline,
                            onPressed: () => context.go('/app/consult'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlineButton(
                            label: 'Retake',
                            icon: Icons.refresh,
                            onPressed: () => context.go('/app/ai-analyzing'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: AppText.h4.copyWith(color: AppColors.primaryDark));
  }
}

class _Tag extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _Tag(this.label, this.bg, this.fg);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: AppText.small.copyWith(color: fg)),
    );
  }
}

class _IngredientRow extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Color bg;

  const _IngredientRow(this.label, this.icon, this.color, this.bg);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 10),
          Text(label, style: AppText.bodyMedium),
        ],
      ),
    );
  }
}
