import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/user_progress.dart';

class AuthService {
  static const String _currentUserKey = 'current_user';
  static const String _usersKey = 'users';
  static const String _leaderboardKey = 'leaderboard';

  // Sign up
  Future<Map<String, dynamic>> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);
    
    List<User> users = [];
    if (usersJson != null) {
      final List<dynamic> decoded = json.decode(usersJson);
      users = decoded.map((e) => User.fromJson(e)).toList();
    }

    // Check if email or username already exists
    if (users.any((u) => u.email == email)) {
      return {'success': false, 'message': 'Email already registered'};
    }
    if (users.any((u) => u.username == username)) {
      return {'success': false, 'message': 'Username already taken'};
    }

    // Create new user
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: username,
      email: email,
      passwordHash: password, // In production, hash this properly
      createdAt: DateTime.now(),
    );

    users.add(newUser);
    await prefs.setString(_usersKey, json.encode(
      users.map((u) => u.toJson()).toList()
    ));

    // Create user progress
    final progress = UserProgress(username: username);
    await _saveUserProgress(progress);
    await _updateLeaderboard(progress);

    // Set as current user
    await setCurrentUser(newUser);

    return {'success': true, 'user': newUser};
  }

  // Sign in
  Future<Map<String, dynamic>> signIn({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);
    
    if (usersJson == null) {
      return {'success': false, 'message': 'No users found'};
    }

    final List<dynamic> decoded = json.decode(usersJson);
    final users = decoded.map((e) => User.fromJson(e)).toList();

    final user = users.firstWhere(
      (u) => u.email == email && u.passwordHash == password,
      orElse: () => User(
        id: '',
        username: '',
        email: '',
        passwordHash: '',
        createdAt: DateTime.now(),
      ),
    );

    if (user.id.isEmpty) {
      return {'success': false, 'message': 'Invalid email or password'};
    }

    await setCurrentUser(user);
    return {'success': true, 'user': user};
  }

  // Get current user
  Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_currentUserKey);
    
    if (userJson == null) return null;
    
    return User.fromJson(json.decode(userJson));
  }

  // Set current user
  Future<void> setCurrentUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentUserKey, json.encode(user.toJson()));
  }

  // Sign out
  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  // Helper methods to avoid circular dependency
  Future<void> _saveUserProgress(UserProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'user_progress_${progress.username}',
      json.encode(progress.toJson()),
    );
  }

  Future<void> _updateLeaderboard(UserProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    final leaderboardJson = prefs.getString(_leaderboardKey);
    
    List<UserProgress> leaderboard = [];
    if (leaderboardJson != null) {
      final List<dynamic> decoded = json.decode(leaderboardJson);
      leaderboard = decoded.map((e) => UserProgress.fromJson(e)).toList();
    }

    // Update or add user to leaderboard
    final index = leaderboard.indexWhere((u) => u.username == progress.username);
    if (index != -1) {
      leaderboard[index] = progress;
    } else {
      leaderboard.add(progress);
    }

    // Sort by level (descending), then by experience (descending)
    leaderboard.sort((a, b) {
      if (a.level != b.level) {
        return b.level.compareTo(a.level);
      }
      return b.experience.compareTo(a.experience);
    });

    // Keep top 100
    if (leaderboard.length > 100) {
      leaderboard = leaderboard.sublist(0, 100);
    }

    await prefs.setString(_leaderboardKey, json.encode(
      leaderboard.map((u) => u.toJson()).toList()
    ));
  }
}

