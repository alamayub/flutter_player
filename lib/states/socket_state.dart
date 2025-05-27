import 'package:socket_io_client/socket_io_client.dart' as io;

import 'room_state.dart';
class SocketState {
  final io.Socket? socket;
  final List<Map<String, dynamic>> users;
  final List<Room> rooms;
  final Room? currentRoom;

  SocketState({
    this.socket,
    this.users = const [],
    this.rooms = const [],
    this.currentRoom,
  });

  SocketState copyWith({
    io.Socket? socket,
    List<Map<String, dynamic>>? users,
    List<Room>? rooms,
    Room? currentRoom,
  }) {
    return SocketState(
      socket: socket ?? this.socket,
      users: users ?? this.users,
      rooms: rooms ?? this.rooms,
      currentRoom: currentRoom ?? this.currentRoom,
    );
  }
}
