class PlayerState {
  final int index;
  final List<String> videos;

  PlayerState({this.index = 0, this.videos = _videos});

  PlayerState copyWith({int? index, List<String>? videos}) =>
      PlayerState(index: index ?? this.index, videos: videos ?? this.videos);
}

const List<String> _videos = [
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
