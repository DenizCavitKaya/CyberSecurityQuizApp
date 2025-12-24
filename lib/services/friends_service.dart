import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/friend.dart';
import '../models/user_progress.dart';
import 'user_service.dart';

class FriendsService {
  static const String _friendsKey = 'friends';
  static const String _currentUserKey = 'current_user';
  final UserService _userService = UserService();

  Future<String?> _getCurrentUsername() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_currentUserKey);
    if (userJson == null) return null;
    
    try {
      final userData = json.decode(userJson) as Map<String, dynamic>;
      return userData['username'] as String?;
    } catch (e) {
      return null;
    }
  }

  // Get all friends
  Future<List<Friend>> getFriends() async {
    final currentUsername = await _getCurrentUsername();
    if (currentUsername == null) return [];

    final prefs = await SharedPreferences.getInstance();
    final friendsJson = prefs.getString('${_friendsKey}_$currentUsername');
    
    if (friendsJson == null) return [];
    
    try {
      final List<dynamic> decoded = json.decode(friendsJson);
      return decoded.map((e) => Friend.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  // Add a friend
  Future<bool> addFriend(String username) async {
    final currentUsername = await _getCurrentUsername();
    if (currentUsername == null || currentUsername == username) {
      return false;
    }

    final friends = await getFriends();
    if (friends.any((f) => f.username == username)) {
      return false; // Already a friend
    }

    // Get friend's progress to create Friend object
    final allUsers = await _getAllUsers();
    final friendUser = allUsers.firstWhere(
      (u) => u['username'] == username,
      orElse: () => <String, dynamic>{},
    );

    if (friendUser.isEmpty) {
      return false; // User not found
    }

    final friendProgress = await _getUserProgress(username);
    final friend = Friend(
      username: username,
      email: friendUser['email'] ?? '',
      level: friendProgress.level,
      gold: friendProgress.gold,
      isOnline: false,
      lastSeen: DateTime.now(),
    );

    friends.add(friend);
    await _saveFriends(friends);
    return true;
  }

  // Remove a friend
  Future<bool> removeFriend(String username) async {
    final friends = await getFriends();
    friends.removeWhere((f) => f.username == username);
    await _saveFriends(friends);
    return true;
  }

  Future<void> _saveFriends(List<Friend> friends) async {
    final currentUsername = await _getCurrentUsername();
    if (currentUsername == null) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      '${_friendsKey}_$currentUsername',
      json.encode(friends.map((f) => f.toJson()).toList()),
    );
  }

  Future<List<Map<String, dynamic>>> _getAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString('users');
    if (usersJson == null) return [];

    try {
      final List<dynamic> decoded = json.decode(usersJson);
      return decoded.map((e) => e as Map<String, dynamic>).toList();
    } catch (e) {
      return [];
    }
  }

  Future<UserProgress> _getUserProgress(String username) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('user_progress_$username');
    
    if (jsonString != null) {
      return UserProgress.fromJson(json.decode(jsonString));
    }
    
    return UserProgress(username: username);
  }

  // Update friend's progress when they level up
  Future<void> updateFriendProgress(String username, UserProgress progress) async {
    final friends = await getFriends();
    final index = friends.indexWhere((f) => f.username == username);
    if (index != -1) {
      friends[index] = Friend(
        username: username,
        email: friends[index].email,
        level: progress.level,
        gold: progress.gold,
        isOnline: friends[index].isOnline,
        lastSeen: DateTime.now(),
      );
      await _saveFriends(friends);
    }
  }
}




