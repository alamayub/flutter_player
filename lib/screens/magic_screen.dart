import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../config/utils.dart' show showBottomModelDialog;
import '../providers/player_provider.dart';
import '../providers/socket_provider.dart';
import '../states/socket_state.dart';
import '../widgets/generic/custom_appbar.dart';
import '../widgets/messages_list_widget.dart';
import '../widgets/video/video_player_widget.dart';
import '../widgets/videos_list_widget.dart';

class MagicScreen extends HookConsumerWidget {
  const MagicScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videos = ref.watch(videosListProvider);
    final controller = useTabController(initialLength: 2);
    final socketNotifier = ref.read(socketProvider.notifier);
    final socket = ref.watch(socketProvider.select((state) => state.socket));
    final currentRoom = ref.watch(
      socketProvider.select((state) => state.currentRoom),
    );

    ref.listen<SocketState>(socketProvider, (prev, next) {
      if (prev?.currentRoom == null || next.currentRoom == null) {
        context.pop();
      }

      if (prev?.error != next.error && next.error != null) {
        context.showSnackbar(next.error);
      }
    });

    void leaveCloseRoom() {
      if (socket?.id == currentRoom?.hostId) {
        socketNotifier.closeRoom(currentRoom!.id);
      } else {
        socketNotifier.leaveRoom(currentRoom!.id);
      }
    }

    final videoIdController = useTextEditingController();

    return currentRoom == null
        ? Scaffold()
        : Scaffold(
          appBar: CustomAppBar(
            leading: IconButton(
              onPressed: leaveCloseRoom,
              icon: const Icon(Icons.close_rounded),
            ),
            title: SizedBox(
              height: 42,
              child: TextField(
                controller: videoIdController,
                decoration: InputDecoration(
                  labelText: "Add YouTube Video ID",
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (value) {
                  if (value.isNotEmpty) {
                    ref.read(videosListProvider.notifier).addVideo(value);
                    videoIdController.clear();
                    FocusScope.of(context).unfocus();
                  }
                },
              ),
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
                child:
                    videos.isEmpty
                        ? Container(
                          color: Colors.black,
                          child: Center(
                            child: Text(
                              'No videos available',
                              style: context.textTheme.displaySmall?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        )
                        : const VideoPlayerWidget(),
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
