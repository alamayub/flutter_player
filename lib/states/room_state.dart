

class Room {
  final String id;
  final String name;
  final String description;
  final String hostId;
  final List<String> users;

  Room({
    required this.id,
    required this.name,
    required this.description,
    required this.hostId,
    required this.users,
  });

  factory Room.fromJson(Map<String, dynamic> json) => Room(
    id: json['id'],
    name: json['name'],
    description: json['description'],
    hostId: json['hostId'],
    users: List<String>.from(json['users']),
  );
}

