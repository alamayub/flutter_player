import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../config/theme.dart';
import '../providers/auth_provider.dart';
import '../widgets/inputs/text_input.dart';
import 'magic_screen.dart';

class RootScreen extends HookConsumerWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: TextInput(hintText: 'Create room'),
        actions: [
          IconButton(
            onPressed: () => ref.read(authProvider.notifier).logout(),
            icon: const Icon(Icons.logout_rounded, size: 20),
          ),
        ],
      ),
      body: ListView.separated(
        shrinkWrap: true,
        padding: EdgeInsets.all(16).copyWith(top: 8),
        itemBuilder:
            (_, i) => TextButton(
              onPressed: () => context.push(const MagicScreen()),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      offset: Offset(0, 2),
                      color: Colors.black.withAlpha(25),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Room Name',
                            style: context.textTheme.bodyMedium?.copyWith(
                              height: 1,
                              fontWeight: FontWeight.w600,
                              color: ColorConstants.primary,
                            ),
                          ),
                        ),
                        Text(
                          '02:00 PM',
                          style: context.textTheme.labelSmall?.copyWith(
                            height: 1,
                            fontSize: 10,
                            color: ColorConstants.textColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Host: Ayub Alam',
                            style: context.textTheme.labelSmall?.copyWith(
                              height: 1,
                              fontStyle: FontStyle.italic,
                              color: ColorConstants.textColor,
                            ),
                          ),
                        ),
                        Text(
                          '32 Members',
                          style: context.textTheme.labelSmall?.copyWith(
                            height: 1,
                            fontSize: 10,
                            color: ColorConstants.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        separatorBuilder: (_, i) => const SizedBox(height: 12),
        itemCount: 10,
      ),
    );
  }
}
