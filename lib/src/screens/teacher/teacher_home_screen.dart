import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/user_model.dart';
import '../../widgets/dashboard_layout.dart';

class TeacherHomeScreen extends StatelessWidget {
  const TeacherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardLayout(
      title: 'Teacher Dashboard',
      currentIndex: 0,
      userRole: UserRole.teacher,
      body: const Center(
        child: Text('Teacher Dashboard - Coming Soon'),
      ),
    );
  }
}
