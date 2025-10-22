import 'dart:async';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:smart_campus_system/src/services/database_service.dart';

class BluetoothService {
  static final BluetoothService _instance = BluetoothService._internal();
  factory BluetoothService() => _instance;
  BluetoothService._internal();

  final FlutterBluePlus _flutterBlue = FlutterBluePlus.instance;
  final Map<String, DateTime> _lastDetected = {};
  final Map<String, bool> _inRangeStatus = {};
  StreamSubscription<ScanResult>? _scanSubscription;
  Timer? _monitoringTimer;
  bool _isMonitoring = false;
  String? _currentClassId;
  
  // Configuration
  static const String _beaconPrefix = 'SCS_'; // Prefix for our beacons
  static const int _rssiThreshold = -70; // RSSI threshold for proximity
  static const Duration _scanDuration = Duration(seconds: 5);
  static const Duration _monitoringInterval = Duration(seconds: 30);
  static const Duration _presenceThreshold = Duration(minutes: 1);

  // Getters
  bool get isMonitoring => _isMonitoring;
  String? get currentClassId => _currentClassId;

  // Initialize Bluetooth service
  Future<void> initialize() async {
    // Request necessary permissions
    await _requestPermissions();
    
    // Set up state change listener
    _flutterBlue.state.listen((state) {
      if (state == BluetoothState.on) {
        if (_currentClassId != null) {
          startMonitoring(_currentClassId!);
        }
      }
    });
  }

  // Request necessary permissions
  Future<void> _requestPermissions() async {
    final status = await Permission.bluetoothScan.request();
    if (status.isDenied) {
      throw Exception('Bluetooth scan permission denied');
    }

    final connectStatus = await Permission.bluetoothConnect.request();
    if (connectStatus.isDenied) {
      throw Exception('Bluetooth connect permission denied');
    }

    if (await Permission.locationWhenInUse.request().isDenied) {
      throw Exception('Location permission is required for Bluetooth scanning');
    }
  }

  // Start monitoring for beacons in a specific class
  Future<void> startMonitoring(String classId) async {
    if (_isMonitoring && _currentClassId == classId) return;
    
    await stopMonitoring();
    
    _currentClassId = classId;
    _isMonitoring = true;
    
    // Start scanning for beacons
    await _startScanning();
    
    // Set up periodic monitoring
    _monitoringTimer = Timer.periodic(_monitoringInterval, (_) async {
      await _checkPresence();
      await _startScanning();
    });
  }

  // Stop monitoring
  Future<void> stopMonitoring() async {
    await _stopScanning();
    _monitoringTimer?.cancel();
    _monitoringTimer = null;
    _isMonitoring = false;
    _currentClassId = null;
    _lastDetected.clear();
    _inRangeStatus.clear();
  }

  // Start scanning for beacons
  Future<void> _startScanning() async {
    await _stopScanning();
    
    _scanSubscription = _flutterBlue.scan(
      timeout: _scanDuration,
      androidUsesFineLocation: false,
    ).listen((scanResult) {
      _processScanResult(scanResult);
    }, onError: (e) {
      print('Bluetooth scan error: $e');
    });
    
    // Automatically stop scanning after the duration
    Future.delayed(_scanDuration, _stopScanning);
  }

  // Process scan results
  void _processScanResult(ScanResult result) {
    final device = result.device;
    final rssi = result.rssi;
    final now = DateTime.now();
    
    // Check if this is one of our beacons
    if (device.name.startsWith(_beaconPrefix) && rssi > -100) {
      final beaconId = device.id.id;
      _lastDetected[beaconId] = now;
      
      // Check if the device is in range based on RSSI
      final isInRange = rssi >= _rssiThreshold;
      
      // Only process if the status has changed
      if (_inRangeStatus[beaconId] != isInRange) {
        _inRangeStatus[beaconId] = isInRange;
        _handleBeaconStatusChange(beaconId, isInRange);
      }
    }
  }

  // Handle beacon status changes
  void _handleBeaconStatusChange(String beaconId, bool isInRange) async {
    if (_currentClassId == null) return;
    
    // In a real app, you would map beaconId to a specific class/location
    final classId = _currentClassId!;
    
    if (isInRange) {
      // Student entered the class
      print('Student entered class $classId (Beacon: $beaconId)');
      await _markAttendance(classId, isPresent: true);
    } else {
      // Student left the class
      print('Student left class $classId (Beacon: $beaconId)');
      // We'll handle exit in the _checkPresence method
    }
  }

  // Periodically check if students are still present
  Future<void> _checkPresence() async {
    if (_currentClassId == null) return;
    
    final now = DateTime.now();
    final classId = _currentClassId!;
    
    for (final entry in _lastDetected.entries) {
      final beaconId = entry.key;
      final lastSeen = entry.value;
      
      // If we haven't seen the beacon recently, consider the student left
      if (now.difference(lastSeen) > _presenceThreshold) {
        if (_inRangeStatus[beaconId] == true) {
          _inRangeStatus[beaconId] = false;
          print('Student left class $classId (Beacon: $beaconId) - No longer detected');
          await _markAttendance(classId, isPresent: false);
        }
      }
    }
  }

  // Mark attendance in the database
  Future<void> _markAttendance(String classId, {required bool isPresent}) async {
    try {
      // In a real app, you would get the current user's ID
      final userId = 'current_user_id'; // Replace with actual user ID
      
      // Get the current time
      final now = DateTime.now();
      
      // Create or update attendance record
      final db = DatabaseService();
      final attendanceId = '${userId}_${classId}_${now.millisecondsSinceEpoch}';
      
      // In a real app, you would implement this method in your DatabaseService
      // to handle the attendance record creation/update
      await db.handleBluetoothAttendance(
        studentId: userId,
        courseId: classId,
        isInRange: isPresent,
      );
      
      print('Attendance updated: User $userId - Class $classId - Present: $isPresent');
      
    } catch (e) {
      print('Error updating attendance: $e');
    }
  }

  // Stop scanning for beacons
  Future<void> _stopScanning() async {
    await _scanSubscription?.cancel();
    _scanSubscription = null;
    await _flutterBlue.stopScan();
  }

  // Clean up resources
  void dispose() {
    stopMonitoring();
    _scanSubscription?.cancel();
    _monitoringTimer?.cancel();
  }
}
