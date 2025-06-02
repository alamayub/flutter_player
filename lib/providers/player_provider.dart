import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../states/player_state.dart';

class PlayerNotifier extends StateNotifier<PlayerState> {
  PlayerNotifier() : super(PlayerState());

  void nextVideo() {
    if (state.index < state.videos.length - 1) {
      state = state.copyWith(index: state.index + 1);
    }
  }

  void previousVideo() {
    if (state.index > 0) {
      state = state.copyWith(index: state.index - 1);
    }
  }

  void changeIndex(int index) {
    if (index < 0 || index >= state.videos.length) return;
    state = state.copyWith(index: index);
  }
}

final playerProvider = StateNotifierProvider<PlayerNotifier, PlayerState>(
  (ref) => PlayerNotifier(),
);
