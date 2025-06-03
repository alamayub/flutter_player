import 'package:hooks_riverpod/hooks_riverpod.dart';

final videosListProvider =
    StateNotifierProvider<VideoIdListNotifier, List<String>>(
      (ref) => VideoIdListNotifier(ref),
    );

class VideoIdListNotifier extends StateNotifier<List<String>> {
  final Ref ref;
  VideoIdListNotifier(this.ref) : super([]);

  void changeIndex(int index) {
    if (index >= 0 && index < state.length) {
      ref.read(videoIndexProvider.notifier).state = index;
    }
  }
}

final videoIndexProvider = StateProvider<int>((ref) => 0);
final isLoopingProvider = StateProvider<bool>((ref) => false);
final isShuffleProvider = StateProvider<bool>((ref) => false);
final isMuteProvider = StateProvider<bool>((ref) => false);

final videos = [
  '-BOWrHtthyc',
  '1_WaSnOnu1Q',
  'E4ZJxhyAaH8',
  'nDv3KdMh_Qw',
  'p_oYiDR6S0E',
  'hdNg1TAtAHg',
  'JSLHveDmdjY',
  'hHuG7FIKgtc',
  'gkCKTuR-ECI',
  '-S1IhJ_DHjw',
  'l5sgIqzlPXc',
  'h5-Kq9k3zeo',
  'WLXkcfvc4Lk',
  'zing4uQ3dR4',
];
