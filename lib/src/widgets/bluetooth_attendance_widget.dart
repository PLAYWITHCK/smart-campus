import 'package:flutter/material.dart';

/// A placeholder widget for Bluetooth attendance functionality
/// This is a simplified version that works on all platforms
class BluetoothAttendanceWidget extends StatelessWidget {
  final String classId;
  final String className;
  final String roomNumber;
  final VoidCallback onAttendanceMarked;

  const BluetoothAttendanceWidget({
    Key? key,
    required this.classId,
    required this.className,
    required this.roomNumber,
    required this.onAttendanceMarked,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.bluetooth_disabled, size: 24, color: Colors.grey),
                SizedBox(width: 8),
                Text(
                  'Bluetooth Attendance',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Class: $className',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Room: $roomNumber',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            const Text(
              'Bluetooth functionality is currently only available on mobile devices.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 8),
            const Text(
              'Please use the mobile app for Bluetooth attendance tracking.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
