import 'dart:developer' show log;

import 'package:firebase_core/firebase_core.dart' show Firebase;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show FutureProvider, StateProvider;

import '../config/firebase_config.dart';

final loadingProvider = StateProvider<bool>((ref) => false);

final appStartupProvider = FutureProvider<void>((ref) async {
  try {
    log('Initializing app dependencies...');
    await Firebase.initializeApp(options: FirebaseConfig.currentPlatform);
    log('App dependencies initialized successfully!');
  } catch (e) {
    throw Exception('Failed to initialize app dependencies: $e');
  }
});
