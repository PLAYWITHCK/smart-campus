import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/user_model.dart';
import 'database_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final DatabaseService _db = DatabaseService();

  // Auth change user stream
  Stream<UserModel?> get user {
    return _auth.authStateChanges().asyncMap(_userFromFirebaseUser);
  }

  // Create user object based on Firebase User
  Future<UserModel?> _userFromFirebaseUser(User? user) async {
    if (user == null) return null;
    
    // Get additional user data from Firestore
    final userData = await _db.getUserData(user.uid);
    
    return UserModel(
      id: user.uid,
      name: user.displayName ?? 'No Name',
      email: user.email ?? '',
      photoUrl: user.photoURL,
      role: _determineUserRole(userData?['role'] ?? 'student'),
      createdAt: user.metadata.creationTime ?? DateTime.now(),
      lastLoginAt: user.metadata.lastSignInTime,
    );
  }

  UserRole _determineUserRole(String role) {
    switch (role.toLowerCase()) {
      case 'teacher':
        return UserRole.teacher;
      case 'admin':
        return UserRole.admin;
      case 'student':
      default:
        return UserRole.student;
    }
  }

  // Sign in with email & password
  Future<UserModel?> signInWithEmailAndPassword(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      
      return _userFromFirebaseUser(credential.user);
    } catch (e) {
      print('Error signing in with email and password: $e');
      return null;
    }
  }

  // Register with email & password
  Future<UserModel?> registerWithEmailAndPassword(
    String email, 
    String password, 
    String name, 
    UserRole role,
  ) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      
      // Update user profile
      await credential.user?.updateDisplayName(name);
      
      // Create user in Firestore
      final userModel = UserModel(
        id: credential.user!.uid,
        name: name,
        email: email.trim(),
        role: role,
        createdAt: DateTime.now(),
        additionalInfo: {
          'role': role.toString().split('.').last,
          'createdAt': DateTime.now().toIso8601String(),
        },
      );
      
      await _db.createUser(userModel);
      
      return userModel;
    } catch (e) {
      print('Error registering with email and password: $e');
      return null;
    }
  }

  // Sign in with Google
  Future<UserModel?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      
      if (user != null) {
        // Check if user exists in Firestore, if not create a new one
        final userData = await _db.getUserData(user.uid);
        if (userData == null) {
          final newUser = UserModel(
            id: user.uid,
            name: user.displayName ?? 'No Name',
            email: user.email ?? '',
            photoUrl: user.photoURL,
            role: UserRole.student, // Default role
            createdAt: DateTime.now(),
            additionalInfo: {
              'role': 'student',
              'createdAt': DateTime.now().toIso8601String(),
            },
          );
          await _db.createUser(newUser);
          return newUser;
        }
      }
      
      return _userFromFirebaseUser(user);
    } catch (e) {
      print('Error signing in with Google: $e');
      return null;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
    } catch (e) {
      print('Error signing out: $e');
      rethrow;
    }
  }

  // Get current user
  Future<UserModel?> getCurrentUser() async {
    final user = _auth.currentUser;
    return _userFromFirebaseUser(user);
  }
}
