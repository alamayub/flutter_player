import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth, User;
import 'package:flutter/foundation.dart' show immutable;
import 'package:hooks_riverpod/hooks_riverpod.dart' show Provider;

import '../config/extensions.dart' show FirebaseErrorHandler;

final _auth = FirebaseAuth.instance;

@immutable
class AuthService {
  const AuthService();

  User? get currentUser => _auth.currentUser;

  Stream<User?> authStateChanges() => _auth.authStateChanges();
  Stream<User?> userChanges() => _auth.userChanges();

  /// login with email & password
  Future<User?> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      var userCred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCred.user;
    } catch (e) {
      throw e.firebaseErrorMessage;
    }
  }

  /// register with email & password
  Future<User?> registerWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      var userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (userCred.user != null) {
        await userCred.user?.sendEmailVerification();
        await userCred.user?.updateProfile(displayName: name);
        await userCred.user?.reload();
      }
      return userCred.user;
    } catch (e) {
      throw e.firebaseErrorMessage;
    }
  }

  /// logout
  Future<void> logout() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw e.firebaseErrorMessage;
    }
  }
}

final authServiceProvider = Provider((_) => AuthService());
