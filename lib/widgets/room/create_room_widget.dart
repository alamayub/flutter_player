import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/socket_provider.dart';
import '../inputs/text_input.dart';

class CreateRoomWidget extends HookConsumerWidget {
  const CreateRoomWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nameController = useTextEditingController();
    final descriptionController = useTextEditingController();
    final formKey = useMemoized(() => GlobalKey<FormState>());

    return SafeArea(
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextInput(hintText: 'Room Name', controller: nameController),
            const SizedBox(height: 12),
            TextInput(
              controller: descriptionController,
              hintText: 'Room Description',
              maxLines: 3,
            ),
            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    final name = nameController.text.trim();
                    final description = descriptionController.text.trim();
                    ref
                        .read(socketProvider.notifier)
                        .createRoom(name, description);
                    Navigator.of(context).pop();
                  }
                },
                child: const Text('Create Room'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
