import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:flowfi/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:flowfi/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:flowfi/features/auth/presentation/screens/login_screen.dart';
import 'package:flowfi/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:flowfi/features/expenses/presentation/screens/add_expense_screen.dart';
import 'package:flowfi/features/insights/presentation/screens/insights_feed_screen.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('Coming soon: $title')),
    );
  }
}

final appRouterExporterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/add-expense',
        builder: (context, state) => const AddExpenseScreen(),
      ),
      GoRoute(
        path: '/insights',
        builder: (context, state) => const InsightsFeedScreen(),
      ),
    ],
  );
});
