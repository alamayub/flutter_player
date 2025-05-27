import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

import '../states/room_state.dart';
import '../states/socket_state.dart';

class SocketNotifier extends StateNotifier<SocketState> {
  SocketNotifier() : super(SocketState());

  void connect(Map<String, dynamic> user) {
    final socket = io.io('http://localhost:3000', {
      'transports': ['websocket'],
      'autoConnect': true,
    });

    socket.connect();

    socket.onConnect((_) {
      socket.emit('join', {'user': user});
    });

    socket.on('userList', (data) {
      state = state.copyWith(users: List<Map<String, dynamic>>.from(data));
    });

    socket.on('rooms', (data) {
      state = state.copyWith(
        rooms: List<Room>.from(data.map((r) => Room.fromJson(r))),
      );
    });

    socket.on('roomUpdate', (data) {
      state = state.copyWith(currentRoom: Room.fromJson(data));
    });

    socket.on('roomClosed', (data) {
      state = state.copyWith(currentRoom: null);
    });

    socket.on('kicked', (data) {
      state = state.copyWith(currentRoom: null);
    });

    state = state.copyWith(socket: socket);
  }

  void disconnect() {
    state.socket?.disconnect();
    state = SocketState();
  }

  void reconnect(Map<String, dynamic> user) {
    if (state.socket?.disconnected ?? true) {
      connect(user);
    }
  }

  void createRoom(String name, String description) {
    state.socket?.emit('createRoom', {
      'name': name,
      'description': description,
    });
  }

  void joinRoom(String roomId) {
    state.socket?.emit('joinRoom', {'roomId': roomId});
  }

  void leaveRoom(String roomId) {
    state.socket?.emit('leaveRoom', {'roomId': roomId});
    state = state.copyWith(currentRoom: null);
  }

  void closeRoom(String roomId) {
    state.socket?.emit('closeRoom', {'roomId': roomId});
  }

  void kickUser(String roomId, String userId) {
    state.socket?.emit('removeUser', {'roomId': roomId, 'userId': userId});
  }
}
