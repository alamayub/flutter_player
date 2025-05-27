import 'package:firebase_auth/firebase_auth.dart' show User;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show Ref, StateNotifier, StateNotifierProvider;

import '../services/auth_service.dart' show authServiceProvider;
import 'global_provider.dart' show loadingProvider;
import 'socket_provider.dart';

class AuthNotifier extends StateNotifier<User?> {
  final Ref ref;

  AuthNotifier(this.ref) : super(ref.read(authServiceProvider).currentUser) {
    _checkAuth();
  }

  /// 🔹 **Check if User is Authenticated*
  void _checkAuth() {
    ref.read(authServiceProvider).authStateChanges().listen((data) {
      state = data;
      final socketNotifier = ref.read(socketProvider.notifier);
      if (data != null) {
        socketNotifier.connect({
          'uid': data.uid,
          'email': data.email,
          'name': data.displayName ?? 'Anonymous',
        });
      } else {
        socketNotifier.disconnect();
      }
    });
  }

  /// 🔹 **Login with Email & Password
  Future<void> login({required String email, required String password}) async {
    try {
      ref.read(loadingProvider.notifier).state = true;
      var user = await ref
          .read(authServiceProvider)
          .loginWithEmailAndPassword(email: email, password: password);
      state = user;
    } catch (e) {
      throw e.toString();
    } finally {
      ref.read(loadingProvider.notifier).state = false;
    }
  }

  /// 🔹 **Register a New User**
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      ref.read(loadingProvider.notifier).state = true;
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
    } finally {
      ref.read(loadingProvider.notifier).state = false;
    }
  }

  /// 🔹 **Logout**
  Future<void> logout() async {
    try {
      ref.read(loadingProvider.notifier).state = true;
      await ref.read(authServiceProvider).logout();
      state = null;
    } catch (e) {
      throw e.toString();
    } finally {
      ref.read(loadingProvider.notifier).state = false;
    }
  }
}

/// Provide AuthNotifier as a global state
final authProvider = StateNotifierProvider<AuthNotifier, User?>((ref) {
  ref.keepAlive();
  return AuthNotifier(ref);
});
