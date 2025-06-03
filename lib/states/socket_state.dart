import 'package:socket_io_client/socket_io_client.dart' as io;

import 'room_state.dart';

class SocketState {
  final io.Socket? socket;
  final List<Map<String, dynamic>> users;
  final List<RoomState> rooms;
  final RoomState? currentRoom;
  final String? error;

  SocketState({
    this.socket,
    this.users = const [],
    this.rooms = const [],
    this.currentRoom,
    this.error,
  });

  SocketState copyWith({
    io.Socket? socket,
    List<Map<String, dynamic>>? users,
    List<RoomState>? rooms,
    RoomState? currentRoom,
    String? error,
  }) => SocketState(
    socket: socket ?? this.socket,
    users: users ?? this.users,
    rooms: rooms ?? this.rooms,
    currentRoom: currentRoom ?? this.currentRoom,
    error: error ?? this.error,
  );
}
