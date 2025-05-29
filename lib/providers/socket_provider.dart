import 'dart:developer';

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
      log('inside userList');
    });

    socket.on('rooms', (data) {
      state = state.copyWith(
        rooms: List<RoomState>.from(data.map((r) => RoomState.fromJson(r))),
      );
      log('inside rooms');
    });

    socket.on('roomUpdate', (data) {
      state = state.copyWith(currentRoom: RoomState.fromJson(data));
      log('INSIDE roomUpdate');
    });

    socket.on('roomClosed', (data) {
      state = state.copyWith(currentRoom: null);
      log('inside roomClosed');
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
  }

  void closeRoom(String roomId) {
    state.socket?.emit('closeRoom', {'roomId': roomId});
  }

  void kickUser(String roomId, String userId) {
    state.socket?.emit('removeUser', {'roomId': roomId, 'userId': userId});
  }
}

final socketProvider = StateNotifierProvider<SocketNotifier, SocketState>(
  (ref) => SocketNotifier(),
);
