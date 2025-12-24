class CategoryProgress {
  final String categoryId; // e.g., 'cybersecurity_tools', 'terminal_commands', 'browser_penetration'
  final int level; // Starts at 1, increases with correct answers
  final int correctAnswers; // Count of correct answers in this category
  final int totalAnswers; // Total answers in this category

  CategoryProgress({
    required this.categoryId,
    this.level = 1,
    this.correctAnswers = 0,
    this.totalAnswers = 0,
  });

  // Level up when reaching certain correct answer thresholds
  // Level 1: 0-4 correct, Level 2: 5-9, Level 3: 10-19, etc.
  int get calculatedLevel {
    if (correctAnswers < 5) return 1;
    if (correctAnswers < 10) return 2;
    if (correctAnswers < 20) return 3;
    if (correctAnswers < 35) return 4;
    if (correctAnswers < 55) return 5;
    if (correctAnswers < 80) return 6;
    if (correctAnswers < 110) return 7;
    if (correctAnswers < 145) return 8;
    if (correctAnswers < 185) return 9;
    return 10;
  }

  CategoryProgress copyWith({
    String? categoryId,
    int? level,
    int? correctAnswers,
    int? totalAnswers,
  }) {
    return CategoryProgress(
      categoryId: categoryId ?? this.categoryId,
      level: level ?? this.level,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      totalAnswers: totalAnswers ?? this.totalAnswers,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'level': level,
      'correctAnswers': correctAnswers,
      'totalAnswers': totalAnswers,
    };
  }

  factory CategoryProgress.fromJson(Map<String, dynamic> json) {
    return CategoryProgress(
      categoryId: json['categoryId'] ?? '',
      level: json['level'] ?? 1,
      correctAnswers: json['correctAnswers'] ?? 0,
      totalAnswers: json['totalAnswers'] ?? 0,
    );
  }
}

