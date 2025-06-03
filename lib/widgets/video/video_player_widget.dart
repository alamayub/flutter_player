import 'dart:math' show Random;

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useEffect, useMemoized;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../providers/player_provider.dart';

class VideoPlayerWidget extends HookConsumerWidget {
  const VideoPlayerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoIds = ref.watch(videosListProvider);
    final currentIndex = ref.watch(videoIndexProvider);
    final isLooping = ref.watch(isLoopingProvider);
    final isShuffle = ref.watch(isShuffleProvider);
    final isMute = ref.watch(isMuteProvider);

    final controller = useMemoized(
      () => YoutubePlayerController(
        initialVideoId: videoIds[currentIndex],
        flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
      ),
      [],
    );

    useEffect(() {
      if (isMute) {
        controller.mute();
      } else {
        controller.unMute();
      }
      return null;
    }, [isMute]);

    useEffect(() {
      controller.load(videoIds[currentIndex]);
      return null;
    }, [currentIndex]);

    useEffect(() {
      return controller.dispose;
    }, [controller]);

    useEffect(() {
      void listener() {
        if (controller.value.playerState == PlayerState.ended) {
          if (isLooping) {
            controller.seekTo(Duration.zero);
            controller.play();
          } else {
            if (isShuffle) {
              final random = Random();
              int next = currentIndex;
              while (next == currentIndex && videoIds.length > 1) {
                next = random.nextInt(videoIds.length);
              }
              ref.read(videoIndexProvider.notifier).state = next;
            } else if (currentIndex < videoIds.length - 1) {
              ref.read(videoIndexProvider.notifier).state = currentIndex + 1;
            }
          }
        }
      }

      controller.addListener(listener);
      return () => controller.removeListener(listener);
    }, [controller, currentIndex, isLooping, isShuffle]);

    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: controller,
        showVideoProgressIndicator: true,
        // onEnded: (_) => ref.read(videosListProvider.notifier).next(),
      ),
      builder: (_, player) => player,
    );
  }
}
