import '../models/user_model.dart';

/// Mock authentication service for Windows builds (Firebase not supported)
class MockAuthService {
  UserModel? _currentUser;

  // Mock user stream
  Stream<UserModel?> get user => Stream.value(_currentUser);

  // Mock sign in with role selection
  Future<UserModel?> signInWithEmailAndPassword(String email, String password, {UserRole? role}) async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = UserModel(
      id: 'mock_user_id',
      name: 'Test User',
      email: email,
      role: role ?? UserRole.student,
      createdAt: DateTime.now(),
    );
    return _currentUser;
  }

  // Mock Google sign in
  Future<UserModel?> signInWithGoogle() async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = UserModel(
      id: 'mock_google_user_id',
      name: 'Google User',
      email: 'google@example.com',
      role: UserRole.student,
      createdAt: DateTime.now(),
    );
    return _currentUser;
  }

  // Mock sign out
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
  }

  // Mock get current user
  Future<UserModel?> getCurrentUser() async {
    return _currentUser;
  }

  // Mock sign up
  Future<UserModel?> signUpWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = UserModel(
      id: 'mock_new_user_id',
      name: name,
      email: email,
      role: UserRole.student,
      createdAt: DateTime.now(),
    );
    return _currentUser;
  }
}
