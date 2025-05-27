import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/enums.dart';
import '../../config/extensions.dart';
import '../../providers/auth_provider.dart';
import '../generic/notification_card_widget.dart';
import '../inputs/email_input.dart';
import '../inputs/password_input.dart';

class LoginCardWidget extends HookConsumerWidget {
  const LoginCardWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var formKey = useMemoized(() => GlobalKey<FormState>());
    var email = useTextEditingController();
    var password = useTextEditingController();
    return Form(
      key: formKey,
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(16),
        physics: const BouncingScrollPhysics(),
        children: [
          EmailInputWidget(controller: email),
          const SizedBox(height: 12),
          PasswordInputWidget(controller: password),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              icon: Icon(Icons.login),
              label: Text('Login'),
              onPressed: () async {
                try {
                  if (formKey.currentState!.validate()) {
                    FocusScope.of(context).unfocus();
                    ref
                        .read(authProvider.notifier)
                        .login(
                          email: email.text.trim().toLowerCase(),
                          password: password.text.trim(),
                        );
                  } else {
                    final card = NotificationCardWidget(
                      type: NotificationType.warning,
                      title: 'Validation Error',
                      body: 'Please fill in all fields',
                    );
                    context.showSnackbar(card);
                  }
                } catch (e) {
                  final card = NotificationCardWidget(
                    type: NotificationType.error,
                    title: 'Login Failed',
                    body: e.toString(),
                  );
                  context.showSnackbar(card);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
