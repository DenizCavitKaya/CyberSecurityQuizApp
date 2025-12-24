class Streak {
  final int currentStreak;
  final DateTime lastActiveDate;
  final String currentTitle;
  final List<String> unlockedTitles;
  final int totalDaysActive;

  Streak({
    this.currentStreak = 0,
    required this.lastActiveDate,
    this.currentTitle = 'Beginner',
    this.unlockedTitles = const ['Beginner'],
    this.totalDaysActive = 0,
  });

  // Get title based on streak
  String getTitleForStreak(int streak) {
    if (streak >= 100) return 'Cyber Specialist';
    if (streak >= 30) return 'PenTester';
    if (streak >= 7) return 'Bug Bounty Newbie';
    if (streak >= 3) return 'Script Kiddie';
    return 'Beginner';
  }

  // Check if streak should continue
  bool shouldContinueStreak(DateTime today) {
    final difference = today.difference(lastActiveDate).inDays;
    return difference <= 1; // Can continue if same day or next day
  }

  // Calculate new streak
  Streak updateStreak(DateTime today) {
    if (shouldContinueStreak(today)) {
      final newStreak = lastActiveDate.day == today.day 
          ? currentStreak 
          : currentStreak + 1;
      final newTitle = getTitleForStreak(newStreak);
      final titles = List<String>.from(unlockedTitles);
      if (!titles.contains(newTitle)) {
        titles.add(newTitle);
      }
      
      return Streak(
        currentStreak: newStreak,
        lastActiveDate: today,
        currentTitle: newTitle,
        unlockedTitles: titles,
        totalDaysActive: totalDaysActive + 1,
      );
    } else {
      // Streak broken
      return Streak(
        currentStreak: 1,
        lastActiveDate: today,
        currentTitle: 'Beginner',
        unlockedTitles: const ['Beginner'],
        totalDaysActive: totalDaysActive + 1,
      );
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'currentStreak': currentStreak,
      'lastActiveDate': lastActiveDate.toIso8601String(),
      'currentTitle': currentTitle,
      'unlockedTitles': unlockedTitles,
      'totalDaysActive': totalDaysActive,
    };
  }

  factory Streak.fromJson(Map<String, dynamic> json) {
    return Streak(
      currentStreak: json['currentStreak'] ?? 0,
      lastActiveDate: DateTime.parse(json['lastActiveDate']),
      currentTitle: json['currentTitle'] ?? 'Beginner',
      unlockedTitles: List<String>.from(json['unlockedTitles'] ?? ['Beginner']),
      totalDaysActive: json['totalDaysActive'] ?? 0,
    );
  }
}

