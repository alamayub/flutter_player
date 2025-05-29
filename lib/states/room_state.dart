import 'dart:developer';

class RoomState {
  final String id;
  final String name;
  final String description;
  final String hostId;
  final List<Map<String, dynamic>> users;

  RoomState({
    required this.id,
    required this.name,
    required this.description,
    required this.hostId,
    required this.users,
  });

  factory RoomState.fromJson(Map<String, dynamic> json) {
    log('USER ${json.toString()}');
    return RoomState(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      hostId: json['hostId'],
      users: [],
      // users: List<Map<String, dynamic>>.from(json['users']),
    );
  }
}
