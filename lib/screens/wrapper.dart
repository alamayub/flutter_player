import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/auth_provider.dart' show authProvider;
import 'auth_screen.dart';
import 'root_screen.dart';

class Wrapper extends ConsumerWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var user = ref.watch(authProvider);
    return user == null ? const RootScreen() : const AuthScreen();
  }
}
