import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../constants/typography.dart';
import '../../context/skin_provider.dart';
import '../../services/api_client.dart';

class AIAnalyzingScreen extends StatefulWidget {
  const AIAnalyzingScreen({super.key});

  @override
  State<AIAnalyzingScreen> createState() => _AIAnalyzingScreenState();
}

class _AIAnalyzingScreenState extends State<AIAnalyzingScreen>
    with TickerProviderStateMixin {
  late final AnimationController _rotateCtrl;
  late final AnimationController _pulseCtrl;
  late final Animation<double> _rotateAnim;
  late final Animation<double> _pulseAnim;

  Timer? _stepTimer;
  int _currentStep = 0;
  double _progress = 0;
  String? _errorMessage;
  bool _analysisDone = false;

  static const _steps = [
    'Initializing AI engine...',
    'Scanning skin texture patterns...',
    'Analyzing hydration levels...',
    'Detecting skin type...',
    'Identifying concerns...',
    'Checking sensitivity markers...',
    'Generating recommendations...',
    'Finalizing your profile...',
  ];

  @override
  void initState() {
    super.initState();
    _rotateCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 2))
      ..repeat();
    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800))
      ..repeat(reverse: true);

    _rotateAnim = Tween<double>(begin: 0, end: 1).animate(_rotateCtrl);
    _pulseAnim = Tween<double>(begin: 1.0, end: 1.15).animate(
        CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    _startSteps();
    _runAnalysis();
  }

  Future<void> _runAnalysis() async {
    final skinProvider = context.read<SkinProvider>();
    if (!skinProvider.hasPendingAnswers) {
      setState(() {
        _errorMessage =
            'No questionnaire answers found. Please complete the skin quiz again.';
      });
      return;
    }

    try {
      await skinProvider.submitAnalysis();
      if (mounted) {
        setState(() => _analysisDone = true);
        _maybeNavigate();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e is ApiException
              ? e.message
              : 'Could not reach the server. Check that the backend is running.';
        });
      }
    }
  }

  void _startSteps() {
    int step = 0;
    _stepTimer = Timer.periodic(const Duration(milliseconds: 1200), (t) {
      step++;
      if (step < _steps.length) {
        setState(() {
          _currentStep = step;
          _progress = step / _steps.length;
        });
      } else {
        t.cancel();
        setState(() => _progress = 1.0);
        _maybeNavigate();
      }
    });
  }

  void _maybeNavigate() {
    if (_progress < 1.0 || !_analysisDone || _errorMessage != null) return;
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) context.go('/app/skin-result');
    });
  }

  @override
  void dispose() {
    _rotateCtrl.dispose();
    _pulseCtrl.dispose();
    _stepTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.splashGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 180,
                  height: 180,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      RotationTransition(
                        turns: _rotateAnim,
                        child: CustomPaint(
                          size: const Size(160, 160),
                          painter: _OrbitPainter(),
                        ),
                      ),
                      ScaleTransition(
                        scale: _pulseAnim,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: Colors.white.withOpacity(0.3),
                                width: 2),
                          ),
                          child: const Center(
                            child: Text('🧬', style: TextStyle(fontSize: 44)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text('Analyzing Your Skin',
                        style: AppText.h1.copyWith(color: Colors.white),
                        textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    Text(
                      _errorMessage ?? _steps[_currentStep],
                      style: AppText.subtitle
                          .copyWith(color: Colors.white.withOpacity(0.75)),
                      textAlign: TextAlign.center,
                    ),
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 20),
                      TextButton(
                        onPressed: () => context.go('/app/skin-questions'),
                        child: Text(
                          'Back to Questions',
                          style: AppText.bodySemiBold
                              .copyWith(color: Colors.white),
                        ),
                      ),
                    ],
                  ],
                ),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Progress',
                            style: AppText.label.copyWith(
                                color: Colors.white.withOpacity(0.7))),
                        Text('${(_progress * 100).round()}%',
                            style: AppText.bodySemiBold
                                .copyWith(color: Colors.white)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: LinearProgressIndicator(
                        value: _progress,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(Colors.white),
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrbitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;
    final cy = size.height / 2;
    const r = 72.0;
    const dotR = 5.0;
    const count = 6;

    for (int i = 0; i < count; i++) {
      final angle = i * (3.14159265 * 2 / count);
      final dx = cx + r * _cos(angle);
      final dy = cy + r * _sin(angle);
      canvas.drawCircle(Offset(dx, dy), dotR, paint);
    }
  }

  double _cos(double a) => a == 0 ? 1 : (a == 3.14159265) ? -1 : _cosCalc(a);
  double _sin(double a) => _sinCalc(a);

  double _cosCalc(double a) {
    double r = 0, t = 1;
    for (int i = 1; i <= 10; i++) {
      t *= -a * a / (2 * i * (2 * i - 1));
      r += t;
    }
    return 1 + r;
  }

  double _sinCalc(double a) {
    double r = a, t = a;
    for (int i = 1; i <= 10; i++) {
      t *= -a * a / ((2 * i + 1) * 2 * i);
      r += t;
    }
    return r;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
