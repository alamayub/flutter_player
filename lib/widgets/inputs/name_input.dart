import 'package:flutter/material.dart';
import 'package:player/config/extensions.dart';

class NameInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final bool enabled;
  const NameInputWidget({
    super.key,
    required this.controller,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: enabled,
      controller: controller,
      keyboardType: TextInputType.name,
      style: context.textTheme.labelSmall?.copyWith(
        color: context.colorScheme.onSurface,
      ),
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(
        isDense: true,
        hintText: 'Full Name*',
        prefixIcon: Container(
          margin: const EdgeInsets.only(left: 16, right: 10),
          child: const Icon(Icons.person_rounded),
        ),
        prefixIconConstraints: const BoxConstraints(maxHeight: 40),
      ),
      validator: (val) {
        if (val != null) {
          if (RegExp(
            r"^\s*([A-Za-z]{1,}([\.,] |[-']| ))+[A-Za-z]+\.?\s*$",
          ).hasMatch(val)) {
            return null;
          }
        }
        return 'Please enter your full name';
      },
    );
  }
}
