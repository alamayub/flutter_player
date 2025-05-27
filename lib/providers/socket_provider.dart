import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../notifiers/socket_notifier.dart';
import '../states/socket_state.dart';

final socketProvider = StateNotifierProvider<SocketNotifier, SocketState>(
  (ref) => SocketNotifier(),
);
