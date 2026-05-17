import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../context/skin_provider.dart';
import '../../constants/typography.dart';

class _Option {
  final String label;
  final IconData icon;
  final String value;

  const _Option(this.label, this.icon, this.value);
}

class _Question {
  final int id;
  final String category;
  final IconData categoryIcon;
  final String question;
  final List<_Option> options;

  const _Question({
    required this.id,
    required this.category,
    required this.categoryIcon,
    required this.question,
    required this.options,
  });
}

const _questions = [
  _Question(
    id: 1,
    category: 'Primary Concern',
    categoryIcon: Icons.auto_awesome_outlined,
    question: 'What is your main skin concern right now?',
    options: [
      _Option('Acne & Breakouts', Icons.medical_services_outlined, 'acne'),
      _Option('Dryness & Flakiness', Icons.water_drop_outlined, 'dryness'),
      _Option('Oily & Shiny Skin', Icons.wb_sunny_outlined, 'oily'),
      _Option('Uneven Skin Tone', Icons.palette_outlined, 'tone'),
      _Option('Fine Lines & Aging', Icons.access_time_outlined, 'aging'),
      _Option('Sensitivity & Redness', Icons.shield_outlined, 'sensitive'),
    ],
  ),
  _Question(
    id: 2,
    category: 'Skin Feeling',
    categoryIcon: Icons.back_hand_outlined,
    question: 'How does your skin feel right after cleansing?',
    options: [
      _Option('Tight & Very Dry', Icons.remove_circle_outline, 'very_dry'),
      _Option('Comfortable & Normal', Icons.check_circle_outline, 'normal'),
      _Option('Slightly Oily', Icons.cloud_outlined, 'slightly_oily'),
      _Option('Very Oily & Greasy', Icons.circle_outlined, 'oily'),
    ],
  ),
  _Question(
    id: 3,
    category: 'Midday Check',
    categoryIcon: Icons.wb_sunny_outlined,
    question: 'By midday, how does your skin usually look?',
    options: [
      _Option('Matte & Balanced', Icons.done_all, 'matte'),
      _Option('Slightly Shiny', Icons.flash_on_outlined, 'slightly_shiny'),
      _Option('Shiny T-Zone Only', Icons.call_split_outlined, 't_zone'),
      _Option('Shiny All Over', Icons.wb_sunny, 'all_shiny'),
    ],
  ),
  _Question(
    id: 4,
    category: 'Breakouts',
    categoryIcon: Icons.warning_amber_outlined,
    question: 'How frequently do you experience breakouts?',
    options: [
      _Option('Never', Icons.sentiment_very_satisfied_outlined, 'never'),
      _Option('Rarely (1–2/month)', Icons.thumb_up_outlined, 'rarely'),
      _Option('Sometimes (weekly)', Icons.warning_amber_outlined, 'sometimes'),
      _Option('Frequently (daily)', Icons.priority_high, 'frequently'),
    ],
  ),
  _Question(
    id: 5,
    category: 'Sensitivity',
    categoryIcon: Icons.shield_outlined,
    question: 'How sensitive is your skin to new products?',
    options: [
      _Option('Not at all sensitive', Icons.shield_outlined, 'not_sensitive'),
      _Option('Slightly sensitive', Icons.security_outlined, 'slightly'),
      _Option('Moderately sensitive', Icons.warning_amber_outlined, 'moderate'),
      _Option('Very reactive & sensitive', Icons.dangerous_outlined, 'very_sensitive'),
    ],
  ),
  _Question(
    id: 6,
    category: 'Lifestyle',
    categoryIcon: Icons.water_drop_outlined,
    question: 'How much water do you drink daily?',
    options: [
      _Option('Less than 4 glasses', Icons.remove_outlined, 'low'),
      _Option('4–6 glasses', Icons.water_drop_outlined, 'medium'),
      _Option('6–8 glasses', Icons.check_outlined, 'good'),
      _Option('More than 8 glasses', Icons.emoji_events_outlined, 'excellent'),
    ],
  ),
  _Question(
    id: 7,
    category: 'Sleep & Recovery',
    categoryIcon: Icons.nightlight_outlined,
    question: 'How many hours of sleep do you typically get?',
    options: [
      _Option('Less than 5 hours', Icons.battery_0_bar_outlined, 'poor'),
      _Option('5–6 hours', Icons.battery_3_bar_outlined, 'fair'),
      _Option('6–8 hours (ideal)', Icons.check_circle_outline, 'good'),
      _Option('More than 8 hours', Icons.bed_outlined, 'excellent'),
    ],
  ),
];

class SkinQuestionsScreen extends StatefulWidget {
  const SkinQuestionsScreen({super.key});

  @override
  State<SkinQuestionsScreen> createState() => _SkinQuestionsScreenState();
}

class _SkinQuestionsScreenState extends State<SkinQuestionsScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  final Map<int, String> _answers = {};
  late AnimationController _slideCtrl;
  late Animation<Offset> _slideAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _slideCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    _slideAnim = Tween<Offset>(
            begin: const Offset(1, 0), end: Offset.zero)
        .animate(
            CurvedAnimation(parent: _slideCtrl, curve: Curves.easeOut));
    _fadeAnim = CurvedAnimation(parent: _slideCtrl, curve: Curves.easeIn);
    _slideCtrl.forward();
  }

  @override
  void dispose() {
    _slideCtrl.dispose();
    super.dispose();
  }

  _Question get _current => _questions[_currentIndex];
  String? get _selected => _answers[_current.id];
  bool get _isLast => _currentIndex == _questions.length - 1;

  void _selectOption(String value) {
    setState(() => _answers[_current.id] = value);
  }

  Future<void> _animateNext() async {
    _slideCtrl.reset();
    _slideAnim = Tween<Offset>(
            begin: const Offset(1, 0), end: Offset.zero)
        .animate(
            CurvedAnimation(parent: _slideCtrl, curve: Curves.easeOut));
    await _slideCtrl.forward();
  }

  Future<void> _handleNext() async {
    if (_selected == null) return;
    if (_isLast) {
      context.read<SkinProvider>().setPendingAnswers(_answers);
      context.go('/app/ai-analyzing');
    } else {
      setState(() => _currentIndex++);
      await _animateNext();
    }
  }

  void _handleBack() {
    if (_currentIndex == 0) {
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/app/start-assessment');
      }
    } else {
      setState(() => _currentIndex--);
      _slideCtrl.reset();
      _slideAnim = Tween<Offset>(
              begin: const Offset(-1, 0), end: Offset.zero)
          .animate(
              CurvedAnimation(parent: _slideCtrl, curve: Curves.easeOut));
      _slideCtrl.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final safeArea = MediaQuery.of(context).padding;
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.lightGreen),
        child: Padding(
          padding: EdgeInsets.only(
            top: safeArea.top + 16,
            bottom: safeArea.bottom + 16,
            left: 20,
            right: 20,
          ),
          child: Column(
            children: [
              // Header
              Row(
                children: [
                  GestureDetector(
                    onTap: _handleBack,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: AppColors.backgroundCard,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadow,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.arrow_back,
                          size: 20, color: AppColors.text),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        'Question ${_currentIndex + 1} of ${_questions.length}',
                        style: AppText.label
                            .copyWith(color: AppColors.textSecondary),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF7F0),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.auto_awesome,
                            size: 11, color: AppColors.primary),
                        const SizedBox(width: 4),
                        Text('AI',
                            style: AppText.small
                                .copyWith(color: AppColors.primary,
                                    fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Progress bar
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: AppColors.border,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppColors.primary),
                  minHeight: 5,
                ),
              ),
              const SizedBox(height: 16),

              // Question + options (animated)
              Expanded(
                child: SlideTransition(
                  position: _slideAnim,
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Category chip
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEEF7F0),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(_current.categoryIcon,
                                    size: 13, color: AppColors.primary),
                                const SizedBox(width: 6),
                                Text(_current.category,
                                    style: AppText.small.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Question text
                          Text(_current.question,
                              style: AppText.h2
                                  .copyWith(height: 1.4, fontSize: 20)),
                          const SizedBox(height: 12),

                          // AI hint
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundSecondary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    gradient: AppColors.primaryGradient,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'AI is personalizing your assessment based on your answers',
                                    style: AppText.small
                                        .copyWith(color: AppColors.textSecondary),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Options
                          ...List.generate(_current.options.length, (i) {
                            final opt = _current.options[i];
                            final isSelected = _selected == opt.value;
                            return GestureDetector(
                              onTap: () => _selectOption(opt.value),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFFF0F8F3)
                                      : AppColors.backgroundCard,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.border,
                                    width: 1.5,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: AppColors.shadow,
                                      blurRadius: 4,
                                      offset: Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 180),
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? AppColors.primary
                                            : const Color(0xFFEEF7F0),
                                        borderRadius:
                                            BorderRadius.circular(12),
                                      ),
                                      child: Icon(opt.icon,
                                          size: 18,
                                          color: isSelected
                                              ? Colors.white
                                              : AppColors.primary),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        opt.label,
                                        style: AppText.bodyMedium.copyWith(
                                          color: isSelected
                                              ? AppColors.primaryDark
                                              : AppColors.text,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    if (isSelected)
                                      const Icon(Icons.check_circle,
                                          color: AppColors.primary, size: 20),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Next button + dots
              const SizedBox(height: 12),
              GestureDetector(
                onTap: _selected != null ? _handleNext : null,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  decoration: BoxDecoration(
                    gradient: _selected != null
                        ? AppColors.primaryGradient
                        : const LinearGradient(
                            colors: [Color(0xFFC0C0C0), Color(0xFFA0A0A0)]),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _isLast ? 'Analyze My Skin' : 'Next Question',
                        style: AppText.buttonText,
                      ),
                      const SizedBox(width: 10),
                      Icon(
                        _isLast ? Icons.auto_awesome : Icons.arrow_forward,
                        color: Colors.white,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Dot indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_questions.length, (i) {
                  final isActive = i == _currentIndex;
                  final isAnswered =
                      _answers.containsKey(_questions[i].id) && !isActive;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: isActive ? 20 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppColors.primary
                          : isAnswered
                              ? AppColors.primaryLight.withOpacity(0.5)
                              : AppColors.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
