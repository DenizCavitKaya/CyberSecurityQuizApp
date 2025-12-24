class Friend {
  final String username;
  final String email;
  final int level;
  final int gold;
  final bool isOnline;
  final DateTime lastSeen;

  Friend({
    required this.username,
    required this.email,
    required this.level,
    required this.gold,
    this.isOnline = false,
    required this.lastSeen,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
      'level': level,
      'gold': gold,
      'isOnline': isOnline,
      'lastSeen': lastSeen.toIso8601String(),
    };
  }

  factory Friend.fromJson(Map<String, dynamic> json) {
    return Friend(
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      level: json['level'] ?? 1,
      gold: json['gold'] ?? 0,
      isOnline: json['isOnline'] ?? false,
      lastSeen: DateTime.parse(json['lastSeen'] ?? DateTime.now().toIso8601String()),
    );
  }
}




