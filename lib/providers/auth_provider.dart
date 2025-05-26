import 'package:firebase_auth/firebase_auth.dart' show User;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show Ref, StateNotifier, StateNotifierProvider;

import '../services/auth_service.dart' show authServiceProvider;

class AuthNotifier extends StateNotifier<User?> {
  final Ref ref;

  AuthNotifier(this.ref) : super(null);

  /// 🔹 **Login with Email, Phone, or Custom Token**
  Future<void> login({required String email, required String password}) async {
    try {
      var user = await ref
          .read(authServiceProvider)
          .loginWithEmailAndPassword(email: email, password: password);
      state = user;
    } catch (e) {
      throw e.toString();
    }
  }

  /// 🔹 **Register a New User**
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      var user = await ref
          .read(authServiceProvider)
          .registerWithEmailAndPassword(
            name: name,
            email: email,
            password: password,
          );
      state = user;
    } catch (e) {
      throw e.toString();
    }
  }

  /// 🔹 **Logout**
  Future<void> logout() async {
    try {
      await ref.read(authServiceProvider).logout();
      state = null;
    } catch (e) {
      throw e.toString();
    }
  }
}

/// Provide AuthNotifier as a global state
final authProvider = StateNotifierProvider<AuthNotifier, User?>((ref) {
  ref.keepAlive();
  return AuthNotifier(ref);
});
