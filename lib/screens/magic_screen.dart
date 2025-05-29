import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../config/utils.dart' show showBottomModelDialog;
import '../providers/socket_provider.dart';
import '../states/socket_state.dart';
import '../widgets/generic/custom_appbar.dart';
import '../widgets/messages_list_widget.dart';
import '../widgets/videos_list_widget.dart';

class MagicScreen extends HookConsumerWidget {
  const MagicScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useTabController(initialLength: 2);
    final socketNotifier = ref.read(socketProvider.notifier);
    final socket = ref.watch(socketProvider.select((state) => state.socket));
    final currentRoom = ref.watch(
      socketProvider.select((state) => state.currentRoom),
    );

    ref.listen<SocketState>(socketProvider, (prev, next) {
      log('message ${prev?.currentRoom?.id} ${next.currentRoom?.id}');
      if (prev?.currentRoom == null || next.currentRoom == null) {
        context.pop();
      }
    });

    void leaveCloseRoom() {
      if (socket?.id == currentRoom?.hostId) {
        socketNotifier.closeRoom(currentRoom!.id);
      } else {
        socketNotifier.leaveRoom(currentRoom!.id);
      }
    }

    return currentRoom == null
        ? Scaffold()
        : Scaffold(
          appBar: CustomAppBar(
            leading: IconButton(
              onPressed: leaveCloseRoom,
              icon: const Icon(Icons.close_rounded),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentRoom.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleSmall,
                ),
                Text(
                  currentRoom.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelSmall,
                ),
              ],
            ),
            actions: [
              PopupMenuButton<int>(
                icon: const Icon(Icons.more_vert),
                onSelected: (val) {
                  if (val == 0) {
                    showBottomModelDialog(context, const SizedBox());
                  }
                  if (val == 2) {
                    leaveCloseRoom();
                  }
                },
                itemBuilder:
                    (BuildContext context) => [
                      const PopupMenuItem(value: 0, child: Text('Users')),
                      const PopupMenuItem(value: 1, child: Text('Settings')),
                      const PopupMenuItem(value: 2, child: Text('Leave')),
                    ],
              ),
            ],
          ),
          body: Column(
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(color: Colors.red),
              ),
              TabBar(
                controller: controller,
                tabs: ['Videos', 'Messages'].map((e) => Tab(text: e)).toList(),
              ),
              Expanded(
                child: SafeArea(
                  child: TabBarView(
                    controller: controller,
                    children: const [VideosListWidget(), MessagesListWidget()],
                  ),
                ),
              ),
            ],
          ),
        );
  }
}
