import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../constants/colors.dart';
import '../../constants/typography.dart';
import '../../widgets/gradient_button.dart';

class DailyRoutineScreen extends StatefulWidget {
  const DailyRoutineScreen({super.key});

  @override
  State<DailyRoutineScreen> createState() => _DailyRoutineScreenState();
}

class _DailyRoutineScreenState extends State<DailyRoutineScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  static const _morningSteps = [
    _Step(1, 'Gentle Cleanser', 'Use lukewarm water, massage for 60 seconds',
        '30 sec', Icons.water_drop_outlined),
    _Step(2, 'Vitamin C Serum', 'Apply 3-4 drops to face and neck',
        '2 min', Icons.science_outlined),
    _Step(3, 'Niacinamide Serum',
        'Target enlarged pores and uneven tone', '1 min',
        Icons.auto_awesome_outlined),
    _Step(4, 'Lightweight Moisturizer',
        'Lock in moisture without clogging pores', '1 min',
        Icons.spa_outlined),
    _Step(5, 'SPF 50 Sunscreen',
        'Non-negotiable! Apply 15 min before sun exposure', '2 min',
        Icons.wb_sunny_outlined),
  ];

  static const _eveningSteps = [
    _Step(1, 'Micellar Water / Oil Cleanser',
        'Remove makeup and sunscreen thoroughly', '2 min',
        Icons.cleaning_services_outlined),
    _Step(2, 'Foaming Cleanser',
        'Double cleanse for deep pore purification', '60 sec',
        Icons.water_drop_outlined),
    _Step(3, 'Salicylic Acid Toner',
        'Exfoliate and reduce excess oil', '1 min',
        Icons.science_outlined),
    _Step(4, 'Hyaluronic Acid Serum',
        'Deep hydration while you sleep', '2 min',
        Icons.auto_awesome_outlined),
    _Step(5, 'Night Cream / Retinol',
        'Skin cell renewal and anti-aging', '1 min', Icons.nightlight_round),
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
    _tab.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => context.pop(),
                        padding: EdgeInsets.zero,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Daily Routine',
                                style: AppText.h2.copyWith(color: Colors.white)),
                            Text('5 steps to healthy skin',
                                style: AppText.small
                                    .copyWith(color: Colors.white.withOpacity(0.7))),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Tab bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(4),
                    child: TabBar(
                      controller: _tab,
                      indicator: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      dividerColor: Colors.transparent,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelStyle: AppText.bodySemiBold
                          .copyWith(color: AppColors.primary),
                      unselectedLabelStyle: AppText.body
                          .copyWith(color: Colors.white),
                      tabs: const [
                        Tab(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.wb_sunny_outlined, size: 14),
                              SizedBox(width: 6),
                              Text('Morning'),
                            ],
                          ),
                        ),
                        Tab(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.nightlight_round, size: 14),
                              SizedBox(width: 6),
                              Text('Evening'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),

            // Steps
            Expanded(
              child: TabBarView(
                controller: _tab,
                children: const [
                  _StepList(steps: _morningSteps),
                  _StepList(steps: _eveningSteps),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: GradientButton(
                label: 'Consult a Dermatologist',
                icon: Icons.people_outline,
                onPressed: () => context.go('/app/consult'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Step {
  final int number;
  final String name;
  final String desc;
  final String time;
  final IconData icon;

  const _Step(this.number, this.name, this.desc, this.time, this.icon);
}

class _StepList extends StatefulWidget {
  final List<_Step> steps;

  const _StepList({required this.steps});

  @override
  State<_StepList> createState() => _StepListState();
}

class _StepListState extends State<_StepList> {
  final Set<int> _checked = {};

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: widget.steps.map((step) {
        final done = _checked.contains(step.number);
        return GestureDetector(
          onTap: () => setState(() {
            if (done) {
              _checked.remove(step.number);
            } else {
              _checked.add(step.number);
            }
          }),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: done
                  ? const Color(0xFFEEF7F0)
                  : AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: done ? AppColors.primary : AppColors.border,
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: done
                        ? AppColors.primary
                        : AppColors.backgroundSecondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: done
                        ? const Icon(Icons.check,
                            color: Colors.white, size: 18)
                        : Icon(step.icon,
                            color: AppColors.primary, size: 20),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text('Step ${step.number}: ',
                              style: AppText.small
                                  .copyWith(color: AppColors.primary)),
                          Expanded(
                            child: Text(
                              step.name,
                              style: AppText.bodySemiBold.copyWith(
                                  decoration: done
                                      ? TextDecoration.lineThrough
                                      : null),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(step.desc, style: AppText.small, maxLines: 2),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundSecondary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(step.time,
                      style: AppText.small
                          .copyWith(color: AppColors.primary)),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
