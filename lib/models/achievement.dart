class Achievement {
  final String id;
  final String nameEn;
  final String nameTr;
  final String descriptionEn;
  final String descriptionTr;
  final String emoji;
  final int requiredLevel;
  final int requiredQuestions;
  final int requiredCorrectAnswers;
  final AchievementType type;

  Achievement({
    required this.id,
    required this.nameEn,
    required this.nameTr,
    required this.descriptionEn,
    required this.descriptionTr,
    required this.emoji,
    this.requiredLevel = 0,
    this.requiredQuestions = 0,
    this.requiredCorrectAnswers = 0,
    required this.type,
  });

  String getName(bool isTurkish) => isTurkish ? nameTr : nameEn;
  String getDescription(bool isTurkish) => isTurkish ? descriptionTr : descriptionEn;
}

enum AchievementType {
  level,
  questions,
  accuracy,
  streak,
}

class UserAchievement {
  final String achievementId;
  final DateTime unlockedAt;

  UserAchievement({
    required this.achievementId,
    required this.unlockedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'achievementId': achievementId,
      'unlockedAt': unlockedAt.toIso8601String(),
    };
  }

  factory UserAchievement.fromJson(Map<String, dynamic> json) {
    return UserAchievement(
      achievementId: json['achievementId'],
      unlockedAt: DateTime.parse(json['unlockedAt']),
    );
  }
}



