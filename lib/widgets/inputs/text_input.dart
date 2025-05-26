import 'package:flutter/material.dart';

import '../../config/extensions.dart';

class TextInput extends StatelessWidget {
  final TextEditingController? controller;
  final Function(String)? onSubmitted;
  final Function(String)? onChanged;
  final String? hintText;
  const TextInput({
    super.key,
    this.controller,
    this.onSubmitted,
    this.onChanged,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: context.textTheme.labelSmall?.copyWith(
        color: context.colorScheme.onSurface,
      ),
      decoration: InputDecoration(hintText: hintText),
      onSubmitted: onSubmitted,
      onChanged: onChanged,
    );
  }
}
