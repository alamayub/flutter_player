import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../config/extensions.dart';

class PasswordInputWidget extends HookWidget {
  final TextEditingController controller;
  final String hintText;
  const PasswordInputWidget({
    super.key,
    required this.controller,
    this.hintText = 'Enter Password*',
  });

  @override
  Widget build(BuildContext context) {
    final hide = useState(true);
    return TextFormField(
      obscureText: hide.value,
      autocorrect: false,
      enableSuggestions: false,
      style: context.textTheme.labelSmall?.copyWith(
        color: context.colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        isDense: true,
        hintText: hintText,
        prefixIcon: Container(
          margin: const EdgeInsets.only(left: 16, right: 10),
          child: const Icon(Icons.lock_rounded),
        ),
        suffixIcon: Container(
          margin: const EdgeInsets.only(left: 10, right: 16),
          child: GestureDetector(
            onTap: () => hide.value = !hide.value,
            child: Icon(
              !hide.value ? Icons.visibility_off : Icons.visibility,
              size: 20,
            ),
          ),
        ),
      ),
      controller: controller,
      keyboardType: TextInputType.visiblePassword,
      validator:
          (val) => val!.length < 6 ? 'Please enter 6 digit password' : null,
    );
  }
}
