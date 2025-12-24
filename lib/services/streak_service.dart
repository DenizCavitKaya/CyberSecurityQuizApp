import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/streak.dart';

class StreakService {
  static const String _streakKey = 'user_streak';

  Future<String?> _getCurrentUsername() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('current_user');
    if (userJson == null) return null;
    
    try {
      final userData = json.decode(userJson) as Map<String, dynamic>;
      return userData['username'] as String?;
    } catch (e) {
      return null;
    }
  }

  String _getStreakKey(String username) {
    return '${_streakKey}_$username';
  }

  // Get user streak
  Future<Streak> getStreak() async {
    final username = await _getCurrentUsername();
    if (username == null) {
      return Streak(lastActiveDate: DateTime.now());
    }

    final prefs = await SharedPreferences.getInstance();
    final streakJson = prefs.getString(_getStreakKey(username));
    
    if (streakJson == null) {
      final newStreak = Streak(lastActiveDate: DateTime.now());
      await saveStreak(newStreak);
      return newStreak;
    }

    try {
      return Streak.fromJson(json.decode(streakJson));
    } catch (e) {
      return Streak(lastActiveDate: DateTime.now());
    }
  }

  // Update streak (call when user is active)
  Future<Streak> updateStreak() async {
    final currentStreak = await getStreak();
    final today = DateTime.now();
    final updatedStreak = currentStreak.updateStreak(today);
    await saveStreak(updatedStreak);
    return updatedStreak;
  }

  // Save streak
  Future<void> saveStreak(Streak streak) async {
    final username = await _getCurrentUsername();
    if (username == null) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _getStreakKey(username),
      json.encode(streak.toJson()),
    );
  }
}

