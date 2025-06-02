import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useEffect, useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../providers/player_provider.dart' show playerProvider;
import '../videos_list_widget.dart';

class VideoPlayerWidget extends ConsumerWidget {
  const VideoPlayerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoNotifier = ref.read(playerProvider.notifier);
    final index = ref.watch(playerProvider.select((state) => state.index));
    final videos = ref.watch(playerProvider.select((state) => state.videos));
    final controller = useMemoized(() {
      return YoutubePlayerController(
        initialVideoId: videos[index],
        flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
      );
    }, []); // Only once

    useEffect(() {
      controller.load(videos[index]); // manually load video on index change
      return null;
    }, [index]);

    useEffect(() {
      return () => controller.dispose();
    }, [controller]);

    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: controller,
        showVideoProgressIndicator: true,
        progressIndicatorColor: Colors.red,
        onEnded: (_) => videoNotifier.nextVideo(),
      ),
      builder: (_, player) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Playing Video ${index + 1} of ${videos.length}'),
          ),
          body: Column(
            children: [
              AspectRatio(aspectRatio: 16 / 9, child: player),
              Expanded(child: VideosListWidget()),
            ],
          ),
        );
      },
    );
  }
}
