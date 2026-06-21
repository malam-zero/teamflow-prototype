import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:teamflow/presentation/screens/screens/dashboard_screen.dart';
import 'package:teamflow/presentation/screens/screens/login_screen.dart';


// Import other screens...

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      // Add other routes here
    ],
    // You can add a global error handler here
    errorBuilder: (context, state) => const Scaffold(
      body: Center(child: Text('Page not found')),
    ),
  );
}
