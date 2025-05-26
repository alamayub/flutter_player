import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../widgets/auth/login_card_widget.dart';
import '../widgets/auth/register_card_widget.dart';

class AuthScreen extends HookWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = useTabController(initialLength: 2);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TabBar(
              controller: controller,
              tabs: ['Login', 'Register'].map((e) => Tab(text: e)).toList(),
            ),
            Expanded(
              child: TabBarView(
                controller: controller,
                children: const [LoginCardWidget(), RegisterCardWidget()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
