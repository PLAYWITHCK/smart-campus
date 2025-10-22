# Smart Campus System - Implementation Roadmap

## Overview
Comprehensive Smart Campus System with three user roles, Bluetooth-based automatic attendance, and modern UI.

## ✅ Completed

### 1. Core Infrastructure
- ✅ Mock authentication service (Windows compatible)
- ✅ Mock database service
- ✅ Fixed Windows build issues
- ✅ Basic routing with go_router

### 2. Enhanced Data Models
- ✅ `student_model.dart` - Student profiles, schedules, events, attendance stats
- ✅ `teacher_model.dart` - Teacher profiles, classes, student attendance details
- ✅ `admin_model.dart` - Admin profiles, system stats, reports, notifications

### 3. Bluetooth Attendance System
- ✅ `bluetooth_attendance_service.dart` - Auto-detection logic
  - Auto-marks when Bluetooth in range
  - Cancels if student leaves before minimum duration (40 mins)
  - Tracks 75-80% threshold for complete attendance
  - Real-time proximity monitoring

## 🚧 Next Steps

### Phase 1: Student Dashboard (Priority: High)
**Files to create:**
- `lib/src/screens/student/student_dashboard.dart` - Main layout with tabs
- `lib/src/screens/student/student_home_tab.dart` - Today's classes
- `lib/src/screens/student/student_analytics_tab.dart` - Attendance graphs
- `lib/src/screens/student/student_courses_tab.dart` - Courses & events
- `lib/src/screens/student/student_settings.dart` - Profile & settings

**Features:**
```dart
Student Dashboard Structure:
├── Top Section
│   ├── Profile photo
│   ├── Name, Roll Number, Birth Date
│   └── QR/Barcode for attendance
├── Bottom Navigation (4 tabs)
│   ├── Home Tab
│   │   ├── Today's classes list
│   │   ├── Bluetooth attendance indicator (green if detected)
│   │   └── Quick actions
│   ├── Analytics Tab
│   │   ├── Monthly attendance chart
│   │   ├── Course-wise breakdown
│   │   ├── Attendance percentage (highlight if >= 75%)
│   │   └── Attendance history
│   ├── Courses & Events Tab
│   │   ├── Ongoing courses
│   │   ├── Upcoming competitions
│   │   └── College announcements
│   └── Settings Tab
│       ├── Edit profile
│       ├── Theme selection
│       ├── Bluetooth settings
│       └── Logout
```

### Phase 2: Teacher Dashboard (Priority: High)
**Files to create:**
- `lib/src/screens/teacher/teacher_dashboard.dart` - Main layout
- `lib/src/screens/teacher/teacher_home_tab.dart` - Today's schedule
- `lib/src/screens/teacher/teacher_live_data_tab.dart` - Real-time attendance
- `lib/src/screens/teacher/teacher_settings.dart` - Settings

**Features:**
```dart
Teacher Dashboard Structure:
├── Top Section
│   ├── Profile info
│   ├── Department
│   └── Subject list
├── Bottom Navigation (3 tabs)
│   ├── Home Tab
│   │   ├── Today's class schedule
│   │   ├── Start/End class buttons
│   │   ├── Attendance overview (Bluetooth auto-detection)
│   │   ├── Manual attendance override
│   │   └── Cancel class option
│   ├── Live Data Tab
│   │   ├── Real-time student count (via Bluetooth)
│   │   ├── Present students list
│   │   ├── Absent students list
│   │   ├── Students who left early
│   │   └── Ongoing events
│   └── Settings Tab
│       ├── Profile edit
│       ├── Notifications
│       └── Logout
```

### Phase 3: Server Head (Admin) Dashboard (Priority: High)
**Files to create:**
- `lib/src/screens/admin/admin_dashboard.dart` - Main layout
- `lib/src/screens/admin/admin_overview_tab.dart` - System stats
- `lib/src/screens/admin/admin_management_tab.dart` - CRUD operations
- `lib/src/screens/admin/admin_reports_tab.dart` - Analytics & reports
- `lib/src/screens/admin/admin_notifications_tab.dart` - Send announcements
- `lib/src/screens/admin/admin_settings.dart` - System configuration

**Features:**
```dart
Admin Dashboard Structure:
├── Top Section
│   ├── College logo & name
│   ├── Quick stats
│   │   ├── Total Students
│   │   ├── Total Teachers
│   │   ├── Departments
│   │   └── Overall Attendance %
├── Bottom Navigation (5 tabs)
│   ├── Dashboard Tab
│   │   ├── System overview
│   │   ├── Today's statistics
│   │   ├── Active classes
│   │   └── Recent activity
│   ├── Management Tab
│   │   ├── Add/Edit/Delete Students
│   │   ├── Add/Edit/Delete Teachers
│   │   ├── Manage Departments
│   │   ├── Create Class Schedules
│   │   └── Course Management
│   ├── Reports Tab
│   │   ├── Attendance reports by date/class/department
│   │   ├── Students with complete attendance (>= 75%)
│   │   ├── Defaulters list
│   │   ├── Export options (PDF, Excel)
│   │   └── Custom date range selection
│   ├── Notifications Tab
│   │   ├── Send to all students
│   │   ├── Send to all teachers
│   │   ├── Send to specific department
│   │   ├── Priority settings
│   │   └── Notification history
│   └── Settings Tab
│       ├── Bluetooth range configuration
│       ├── Attendance thresholds (75-80%)
│       ├── Minimum class duration settings
│       ├── Data backup/restore
│       └── App preferences
```

### Phase 4: UI/UX Enhancements
**Components to create:**
- Modern card designs with shadows
- Smooth animations (Hero, Fade, Slide)
- Responsive layouts (mobile, tablet, desktop)
- Color scheme with proper theming
- Custom widgets:
  - Attendance progress indicators
  - Real-time counters
  - Chart components (pie, bar, line)
  - QR code generator/scanner
  - Profile avatars with placeholders

### Phase 5: Mock Data Service
**File:** `lib/src/services/comprehensive_mock_data.dart`

```dart
Features needed:
- Generate sample students (50-100)
- Generate sample teachers (10-20)
- Generate class schedules
- Generate attendance history
- Generate events and announcements
- Simulate Bluetooth detections
- Calculate statistics
```

## Key Features Implementation Details

### Bluetooth Attendance Logic

```dart
1. Class Starts:
   - Teacher starts class session
   - Bluetooth scanning begins
   - Students' devices detected automatically

2. During Class:
   - Continuous scanning every 30 seconds
   - Students marked present when first detected
   - Track entry time

3. Student Leaves Early:
   - Device goes out of range
   - Check time spent in class
   - If < minimum duration (40 mins): Cancel attendance
   - If >= minimum duration: Mark as present but left early

4. Class Ends:
   - Stop scanning
   - Finalize attendance
   - Calculate statistics
   - Generate report

5. Complete Attendance Calculation:
   - Student attendance % = (Present classes / Total classes) * 100
   - Complete attendance if % >= 75-80%
   - Display with green indicator
```

### Attendance Threshold Rules

```dart
Attendance Levels:
- Excellent: >= 90% (Green)
- Complete: 75-89% (Light Green)
- Warning: 60-74% (Orange)
- Critical: < 60% (Red)

Actions:
- < 75%: Student cannot give exams
- >= 75%: Eligible for exams
- >= 80%: Bonus consideration
```

## UI Design Guidelines

### Color Palette
```dart
Primary: #1976D2 (Blue)
Secondary: #03A9F4 (Light Blue)
Accent: #00BCD4 (Cyan)
Success: #43A047 (Green) - For >= 75% attendance
Warning: #FFA000 (Amber) - For 60-74%
Error: #E53935 (Red) - For < 60%
Background: #F5F5F5
Card: #FFFFFF
Text Primary: #212121
Text Secondary: #757575
```

### Typography
```dart
Headlines: Poppins SemiBold
Body: Poppins Regular
Captions: Poppins Light
Button Labels: Poppins Medium
```

### Components
- Cards with elevation 2-4
- Rounded corners (12-16px)
- Smooth transitions (300ms)
- Bottom navigation with icons
- Floating action buttons for primary actions
- Snackbars for feedback

## File Structure

```
lib/
├── main.dart (✅ Updated with mock services)
├── src/
│   ├── models/ (✅ Created)
│   │   ├── student_model.dart
│   │   ├── teacher_model.dart
│   │   ├── admin_model.dart
│   │   ├── user_model.dart
│   │   ├── course_model.dart
│   │   └── attendance_model.dart
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── login_screen.dart (✅ Updated)
│   │   │   └── splash_screen.dart (✅ Updated)
│   │   ├── student/ (📝 To create)
│   │   │   ├── student_dashboard.dart
│   │   │   ├── student_home_tab.dart
│   │   │   ├── student_analytics_tab.dart
│   │   │   ├── student_courses_tab.dart
│   │   │   └── student_settings.dart
│   │   ├── teacher/ (📝 To create)
│   │   │   ├── teacher_dashboard.dart
│   │   │   ├── teacher_home_tab.dart
│   │   │   ├── teacher_live_data_tab.dart
│   │   │   └── teacher_settings.dart
│   │   └── admin/ (📝 To create)
│   │       ├── admin_dashboard.dart
│   │       ├── admin_overview_tab.dart
│   │       ├── admin_management_tab.dart
│   │       ├── admin_reports_tab.dart
│   │       ├── admin_notifications_tab.dart
│   │       └── admin_settings.dart
│   ├── services/ (✅ Created)
│   │   ├── mock_auth_service.dart
│   │   ├── mock_database_service.dart
│   │   ├── bluetooth_attendance_service.dart
│   │   └── comprehensive_mock_data.dart (📝 To create)
│   ├── widgets/ (📝 To enhance)
│   │   ├── dashboard_layout.dart (✅ Exists)
│   │   ├── attendance_card.dart
│   │   ├── student_list_tile.dart
│   │   ├── class_schedule_card.dart
│   │   ├── stat_card.dart
│   │   ├── chart_widgets.dart
│   │   └── profile_header.dart
│   ├── router/
│   │   └── app_router.dart (✅ Updated)
│   └── theme/
│       └── app_theme.dart (✅ Updated)
```

## Development Priority

### Immediate (This session if tokens allow):
1. ✅ Enhanced data models
2. ✅ Bluetooth attendance service
3. 📝 Comprehensive mock data service
4. 📝 Student dashboard (at least Home tab)

### Next Session:
1. Complete Student dashboard (all tabs)
2. Teacher dashboard
3. Admin dashboard
4. Settings screens
5. UI polish and animations

## Testing Checklist

- [ ] Student can log in and see dashboard
- [ ] Bluetooth attendance auto-detection works
- [ ] Attendance cancels when leaving early
- [ ] 75-80% threshold correctly calculated
- [ ] Teacher can view real-time attendance
- [ ] Teacher can manually override attendance
- [ ] Admin can see system statistics
- [ ] Admin can generate reports
- [ ] All roles can access settings
- [ ] Navigation works smoothly
- [ ] UI is responsive on different screen sizes

## Notes

- Using mock services for Windows compatibility
- All Bluetooth functionality is simulated
- Data persists only in memory (not saved between sessions)
- For production: Integrate real Firebase, real Bluetooth scanning
- Consider using Hive or SharedPreferences for local data persistence
