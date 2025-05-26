import 'package:flutter/material.dart';
import 'package:player/config/extensions.dart';

class EmailInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final bool enabled;
  const EmailInputWidget({
    super.key,
    required this.controller,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: enabled,
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      style: context.textTheme.labelSmall?.copyWith(
        color: context.colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        hintText: 'Email Address*',
        prefixIcon: Container(
          margin: const EdgeInsets.only(left: 16, right: 10),
          child: const Icon(Icons.email_rounded),
        ),
      ),
      validator: (val) {
        if (val != null) {
          if (RegExp(
            r"[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?",
          ).hasMatch(val)) {
            return null;
          }
        }
        return 'Please enter a valid email address';
      },
    );
  }
}
