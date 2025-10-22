import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io' show Platform;
import 'package:smart_campus_system/src/router/app_router.dart';
import 'package:smart_campus_system/src/services/mock_auth_service.dart';
import 'package:smart_campus_system/src/services/mock_database_service.dart';
import 'package:smart_campus_system/src/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Firebase is not supported on Windows due to C++ compatibility issues
  // Using mock services for Windows builds
  
  runApp(
    MultiProvider(
      providers: [
        Provider<MockAuthService>(
          create: (_) => MockAuthService(),
        ),
        Provider<MockDatabaseService>(
          create: (_) => MockDatabaseService(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Smart Campus System',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}

// This widget is the home page of the application.
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
