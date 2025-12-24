import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_progress.dart';

class UserService {
  static const String _leaderboardKey = 'leaderboard';
  static const String _currentUserKey = 'current_user';

  String _getUserProgressKey(String username) {
    return 'user_progress_$username';
  }

  // Get current username from SharedPreferences (breaking circular dependency)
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

  // Get current user progress
  Future<UserProgress> getUserProgress() async {
    final username = await _getCurrentUsername();
    if (username == null) {
      return UserProgress(username: 'Guest');
    }

    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_getUserProgressKey(username));
    
    if (jsonString != null) {
      return UserProgress.fromJson(json.decode(jsonString));
    }
    
    // Default user progress
    final defaultUser = UserProgress(username: username);
    await saveUserProgress(defaultUser);
    return defaultUser;
  }

  // Save user progress
  Future<void> saveUserProgress(UserProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _getUserProgressKey(progress.username),
      json.encode(progress.toJson()),
    );
  }

  // Add experience and handle leveling up
  Future<UserProgress> addExperience(int xp, bool isCorrect) async {
    final progress = await getUserProgress();
    
    int newExperience = progress.experience + xp;
    int newLevel = progress.level;
    int newGold = progress.gold;
    int newTotalAnswered = progress.totalQuestionsAnswered + 1;
    int newCorrectAnswers = progress.correctAnswers + (isCorrect ? 1 : 0);

    // Check if level up
    int currentLevelXP = newLevel * 100;
    while (newExperience >= currentLevelXP) {
      newExperience -= currentLevelXP;
      newLevel++;
      newGold += newLevel * 10; // Earn gold when leveling up
      currentLevelXP = newLevel * 100;
    }

    final updatedProgress = progress.copyWith(
      experience: newExperience,
      level: newLevel,
      gold: newGold,
      totalQuestionsAnswered: newTotalAnswered,
      correctAnswers: newCorrectAnswers,
    );

    await saveUserProgress(updatedProgress);
    await updateLeaderboard(updatedProgress);
    
    return updatedProgress;
  }

  // Update leaderboard
  Future<void> updateLeaderboard(UserProgress progress) async {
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

  // Get leaderboard
  Future<List<UserProgress>> getLeaderboard() async {
    final prefs = await SharedPreferences.getInstance();
    final leaderboardJson = prefs.getString(_leaderboardKey);
    
    if (leaderboardJson != null) {
      final List<dynamic> decoded = json.decode(leaderboardJson);
      return decoded.map((e) => UserProgress.fromJson(e)).toList();
    }
    
    return [];
  }

  // Set username
  Future<void> setUsername(String username) async {
    final progress = await getUserProgress();
    final updatedProgress = progress.copyWith(username: username);
    await saveUserProgress(updatedProgress);
    await updateLeaderboard(updatedProgress);
  }

  // Get user progress by username
  Future<UserProgress?> getUserProgressByUsername(String username) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_getUserProgressKey(username));
    
    if (jsonString != null) {
      return UserProgress.fromJson(json.decode(jsonString));
    }
    
    return null;
  }
}

