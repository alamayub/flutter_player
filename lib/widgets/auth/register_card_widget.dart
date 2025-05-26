import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../providers/auth_provider.dart';
import '../inputs/email_input.dart';
import '../inputs/name_input.dart';
import '../inputs/password_input.dart';

class RegisterCardWidget extends HookConsumerWidget {
  const RegisterCardWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var formKey = useMemoized(() => GlobalKey<FormState>());
    var name = useTextEditingController();
    var email = useTextEditingController();
    var password = useTextEditingController();
    return Form(
      key: formKey,
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(16),
        physics: const BouncingScrollPhysics(),
        children: [
          NameInputWidget(controller: name),
          const SizedBox(height: 12),
          EmailInputWidget(controller: email),
          const SizedBox(height: 12),
          PasswordInputWidget(controller: password),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              label: Text('Register'),
              icon: Icon(Icons.person),
              onPressed: () async {
                try {
                  if (formKey.currentState!.validate()) {
                    FocusScope.of(context).unfocus();
                    ref
                        .read(authProvider.notifier)
                        .register(
                          name: name.text.trim(),
                          email: email.text.trim(),
                          password: password.text.trim(),
                        );
                  }
                } catch (e) {
                  log('message: ${e.toString()}');
                  context.showSnackbar(e.toString());
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
