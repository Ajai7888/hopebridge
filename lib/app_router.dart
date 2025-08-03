import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Common Screens
import 'features/common/screens/splash_screen.dart';
import 'features/common/screens/role_selection_screen.dart';

// Auth Screens
import 'features/auth/screens/citizen_login_screen.dart';
import 'features/auth/screens/citizen_signup_screen.dart';
import 'features/auth/screens/admin_login_screen.dart';
import 'features/auth/screens/admin_signup_screen.dart';

// Citizen Screens
import 'features/citizen/screens/home_screen.dart';

// Admin Screens
import 'features/admin/screens/admin_dashboard.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
    GoRoute(
      path: '/role',
      builder: (context, state) => const RoleSelectionScreen(),
    ),
    GoRoute(
      path: '/citizen/login',
      builder: (context, state) => const CitizenLoginScreen(),
    ),
    GoRoute(
      path: '/citizen/signup',
      builder: (context, state) => const CitizenSignupScreen(),
    ),
    GoRoute(
      path: '/admin/login',
      builder: (context, state) => const AdminLoginScreen(),
    ),
    GoRoute(
      path: '/admin/signup',
      builder: (context, state) => const AdminSignupScreen(),
    ),
    GoRoute(
      path: '/citizen/home',
      builder: (context, state) => const CitizenHomeScreen(),
    ),
    GoRoute(
      path: '/admin/dashboard',
      builder: (context, state) => const AdminDashboardScreen(),
    ),
  ],
);
