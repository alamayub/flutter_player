import 'package:flutter/material.dart';

import '../../config/extensions.dart';

class TextInput extends StatelessWidget {
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final String? hintText;
  final int? maxLines;
  const TextInput({
    super.key,
    this.controller,
    this.onChanged,
    this.hintText,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: context.textTheme.labelSmall?.copyWith(
        color: context.colorScheme.onSurface,
      ),
      maxLines: maxLines,
      keyboardType: TextInputType.multiline,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(hintText: hintText, alignLabelWithHint: true),
      onChanged: onChanged,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'This field cannot be empty';
        }
        return null;
      },
    );
  }
}
