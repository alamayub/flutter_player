import 'package:flutter/material.dart';

// show bottom model
void showBottomModelDialog(BuildContext context, Widget child) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder:
        (context) => Padding(
          padding: EdgeInsets.all(
            24,
          ).copyWith(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: child,
        ),
  );
}
