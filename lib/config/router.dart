import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/policy/policy_detail_screen.dart';
import '../screens/claim/claim_workflow_screen.dart';
import '../screens/claim/claim_processing_screen.dart';
import '../screens/claim/claim_result_screen.dart';
import '../screens/claim/claim_history_screen.dart';
import '../layout/app_shell.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/policy/:id',
          name: 'policy-detail',
          builder: (context, state) {
            final policyId = state.pathParameters['id']!;
            return PolicyDetailScreen(policyId: policyId);
          },
        ),
        GoRoute(
          path: '/claim/form/:policyId',
          name: 'claim-form',
          builder: (context, state) {
            final policyId = state.pathParameters['policyId']!;
            return ClaimWorkflowScreen(policyId: policyId);
          },
        ),
        GoRoute(
          path: '/claim/processing/:id',
          name: 'claim-processing',
          builder: (context, state) {
            final claimId = state.pathParameters['id']!;
            return ClaimProcessingScreen(claimId: claimId);
          },
        ),
        GoRoute(
          path: '/claim/result/:id',
          name: 'claim-result',
          builder: (context, state) {
            final claimId = state.pathParameters['id']!;
            return ClaimResultScreen(claimId: claimId);
          },
        ),
        GoRoute(
          path: '/claims',
          name: 'claim-history',
          builder: (context, state) => const ClaimHistoryScreen(),
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Page not found'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.go('/home'),
            child: const Text('Go Home'),
          ),
        ],
      ),
    ),
  ),
);
