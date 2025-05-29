import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../config/utils.dart' show showBottomModelDialog;
import '../providers/auth_provider.dart';
import '../providers/socket_provider.dart' show socketProvider;
import '../states/socket_state.dart';
import '../widgets/generic/custom_appbar.dart';
import '../widgets/room/create_room_widget.dart';
import '../widgets/room/rooms_list_widget.dart';
import 'magic_screen.dart';

class RootScreen extends HookConsumerWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<SocketState>(socketProvider, (prev, next) {
      if (prev?.currentRoom == null && next.currentRoom != null) {
        context.push(const MagicScreen());
      }
    });

    return Scaffold(
      appBar: CustomAppBar(
        title: Text('Available Rooms'),
        actions: [
          IconButton(
            onPressed: () => ref.read(authProvider.notifier).logout(),
            icon: const Icon(Icons.logout_rounded, size: 20),
          ),
        ],
      ),
      body: const RoomsListWidget(),
      bottomNavigationBar: BottomAppBar(
        child: TextButton(
          onPressed: () {
            showBottomModelDialog(context, const CreateRoomWidget());
          },
          child: const Text('Create Room'),
        ),
      ),
    );
  }
}
