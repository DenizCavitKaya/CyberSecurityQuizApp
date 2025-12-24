import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/achievement.dart';
import '../models/user_progress.dart';
import '../data/achievements.dart';

class AchievementsService {
  static const String _achievementsKey = 'user_achievements';

  // Get unlocked achievements
  Future<List<UserAchievement>> getUnlockedAchievements() async {
    final prefs = await SharedPreferences.getInstance();
    final achievementsJson = prefs.getString(_achievementsKey);
    
    if (achievementsJson == null) return [];
    
    try {
      final List<dynamic> decoded = json.decode(achievementsJson);
      return decoded.map((e) => UserAchievement.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  // Check if achievement is unlocked
  Future<bool> isAchievementUnlocked(String achievementId) async {
    final unlocked = await getUnlockedAchievements();
    return unlocked.any((a) => a.achievementId == achievementId);
  }

  // Unlock an achievement
  Future<void> unlockAchievement(String achievementId) async {
    if (await isAchievementUnlocked(achievementId)) return;

    final unlocked = await getUnlockedAchievements();
    unlocked.add(UserAchievement(
      achievementId: achievementId,
      unlockedAt: DateTime.now(),
    ));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _achievementsKey,
      json.encode(unlocked.map((a) => a.toJson()).toList()),
    );
  }

  // Check and unlock achievements based on user progress
  Future<List<Achievement>> checkAchievements(UserProgress progress) async {
    final allAchievements = Achievements.getAllAchievements();
    final newlyUnlocked = <Achievement>[];

    for (final achievement in allAchievements) {
      if (await isAchievementUnlocked(achievement.id)) continue;

      bool shouldUnlock = false;

      switch (achievement.type) {
        case AchievementType.level:
          shouldUnlock = progress.level >= achievement.requiredLevel;
          break;
        case AchievementType.questions:
          shouldUnlock = progress.totalQuestionsAnswered >= achievement.requiredQuestions;
          break;
        case AchievementType.accuracy:
          if (progress.totalQuestionsAnswered > 0) {
            final accuracy = (progress.correctAnswers / progress.totalQuestionsAnswered) * 100;
            shouldUnlock = accuracy >= 90;
          }
          break;
        case AchievementType.streak:
          // This would need streak tracking - simplified for now
          shouldUnlock = progress.correctAnswers >= achievement.requiredCorrectAnswers;
          break;
      }

      if (shouldUnlock) {
        await unlockAchievement(achievement.id);
        newlyUnlocked.add(achievement);
      }
    }

    return newlyUnlocked;
  }
}



