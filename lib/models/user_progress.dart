class UserProgress {
  final String username;
  final int level;
  final int gold;
  final int experience;
  final int totalQuestionsAnswered;
  final int correctAnswers;

  UserProgress({
    required this.username,
    this.level = 1,
    this.gold = 0,
    this.experience = 0,
    this.totalQuestionsAnswered = 0,
    this.correctAnswers = 0,
  });

  int get experienceForNextLevel {
    return level * 100; // Each level requires level * 100 XP
  }

  double get experienceProgress {
    if (experienceForNextLevel == 0) return 1.0;
    return (experience % experienceForNextLevel) / experienceForNextLevel;
  }

  UserProgress copyWith({
    String? username,
    int? level,
    int? gold,
    int? experience,
    int? totalQuestionsAnswered,
    int? correctAnswers,
  }) {
    return UserProgress(
      username: username ?? this.username,
      level: level ?? this.level,
      gold: gold ?? this.gold,
      experience: experience ?? this.experience,
      totalQuestionsAnswered: totalQuestionsAnswered ?? this.totalQuestionsAnswered,
      correctAnswers: correctAnswers ?? this.correctAnswers,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'level': level,
      'gold': gold,
      'experience': experience,
      'totalQuestionsAnswered': totalQuestionsAnswered,
      'correctAnswers': correctAnswers,
    };
  }

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      username: json['username'] ?? 'Player',
      level: json['level'] ?? 1,
      gold: json['gold'] ?? 0,
      experience: json['experience'] ?? 0,
      totalQuestionsAnswered: json['totalQuestionsAnswered'] ?? 0,
      correctAnswers: json['correctAnswers'] ?? 0,
    );
  }
}




