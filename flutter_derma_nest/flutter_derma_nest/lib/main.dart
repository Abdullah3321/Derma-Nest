import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'context/auth_provider.dart';
import 'context/skin_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/app/start_assessment_screen.dart';
import 'screens/app/skin_questions_screen.dart';
import 'screens/app/ai_analyzing_screen.dart';
import 'screens/app/skin_result_screen.dart';
import 'screens/app/daily_routine_screen.dart';
import 'screens/app/consult_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => SkinProvider()),
      ],
      child: const DermaNestApp(),
    ),
  );
}

class DermaNestApp extends StatelessWidget {
  const DermaNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'DermaNest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4A7C59),
          primary: const Color(0xFF4A7C59),
        ),
        useMaterial3: true,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      routerConfig: _router,
    );
  }
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => const SplashScreen(),
    ),

    // Auth routes
    GoRoute(
      path: '/auth/login',
      builder: (_, __) => const LoginScreen(),
    ),
    GoRoute(
      path: '/auth/register',
      builder: (_, __) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/auth/forgot-password',
      builder: (_, __) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/auth/reset-link-sent',
      builder: (_, __) => const ResetLinkSentScreen(),
    ),
    GoRoute(
      path: '/auth/reset-password',
      builder: (_, __) => const ResetPasswordScreen(),
    ),

    // App routes
    GoRoute(
      path: '/app/start-assessment',
      builder: (_, __) => const StartAssessmentScreen(),
    ),
    GoRoute(
      path: '/app/skin-questions',
      builder: (_, __) => const SkinQuestionsScreen(),
    ),
    GoRoute(
      path: '/app/ai-analyzing',
      builder: (_, __) => const AIAnalyzingScreen(),
    ),
    GoRoute(
      path: '/app/skin-result',
      builder: (_, __) => const SkinResultScreen(),
    ),
    GoRoute(
      path: '/app/daily-routine',
      builder: (_, __) => const DailyRoutineScreen(),
    ),
    GoRoute(
      path: '/app/consult',
      builder: (_, __) => const ConsultScreen(),
    ),
  ],
);
