import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/auth/login_screen.dart';
import '../screens/student/student_home_screen.dart';
import '../screens/student/student_dashboard_new.dart';
import '../screens/teacher/teacher_home_screen.dart';
import '../screens/teacher/teacher_dashboard_new.dart';
import '../screens/admin/admin_home_screen.dart';
import '../screens/admin/admin_dashboard_new.dart';
import '../screens/auth/splash_screen.dart';
import '../models/user_model.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      // Splash Screen
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Auth Flow
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      
      // Student Flow - New Comprehensive Dashboard
      GoRoute(
        path: '/student',
        builder: (context, state) => const StudentDashboardNew(),
      ),
      
      // Teacher Flow - New Comprehensive Dashboard
      GoRoute(
        path: '/teacher',
        builder: (context, state) => const TeacherDashboardNew(),
      ),
      
      // Admin Flow - New Comprehensive Dashboard
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboardNew(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Error: ${state.error}'),
      ),
    ),
    redirect: (BuildContext context, GoRouterState state) {
      // Add your authentication logic here
      // For example, check if user is logged in and their role
      // and redirect accordingly
      return null;
    },
  );

  // Helper method to get the current route
  static String getCurrentRoute() {
    final route = GoRouterState.of(_rootNavigatorKey.currentContext!).uri.path;
    return route;
  }

  // Navigation methods
  static void goToLogin() {
    _rootNavigatorKey.currentContext?.go('/login');
  }

  static void goToStudentHome() {
    _rootNavigatorKey.currentContext?.go('/student');
  }

  static void goToTeacherHome() {
    _rootNavigatorKey.currentContext?.go('/teacher');
  }

  static void goToAdminHome() {
    _rootNavigatorKey.currentContext?.go('/admin');
  }

  static void goBack() {
    _rootNavigatorKey.currentContext?.pop();
  }
}
