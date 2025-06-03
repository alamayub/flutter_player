import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../config/extensions.dart';
import '../providers/player_provider.dart';

class VideosListWidget extends ConsumerWidget {
  const VideosListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(videoIndexProvider);
    final videos = ref.watch(videosListProvider);

    return videos.isEmpty
        ? Center(
          child: Text(
            'No videos available',
            style: context.textTheme.bodyMedium,
          ),
        )
        : ListView.separated(
          shrinkWrap: true,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemBuilder: (_, i) {
            return TextButton(
              onPressed:
                  () => ref.read(videosListProvider.notifier).changeIndex(i),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color:
                      index == i ? context.colorScheme.primary : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Row(
                  children: [
                    Container(
                      width: 90,
                      height: 70,
                      color: Colors.grey[300],
                      child: Center(child: Text('Video $i')),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Video: ${videos[i]}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.bodyMedium?.copyWith(
                              height: 1.15,
                              fontWeight: FontWeight.bold,
                              color:
                                  i == index
                                      ? Colors.white
                                      : context.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'This is the description of the video which will be shown in the list',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.labelSmall?.copyWith(
                              color:
                                  i == index
                                      ? Colors.white70
                                      : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (_, i) => const SizedBox(height: 12),
          itemCount: videos.length,
        );
  }
}
