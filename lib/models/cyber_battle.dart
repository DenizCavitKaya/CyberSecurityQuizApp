class CyberBattle {
  final String id;
  final String player1Username;
  final String player2Username;
  final DateTime startTime;
  final List<BattleQuestion> questions;
  final Map<String, BattleAnswer> player1Answers;
  final Map<String, BattleAnswer> player2Answers;
  final String? winner;
  final bool isFinished;

  CyberBattle({
    required this.id,
    required this.player1Username,
    required this.player2Username,
    required this.startTime,
    required this.questions,
    this.player1Answers = const {},
    this.player2Answers = const {},
    this.winner,
    this.isFinished = false,
  });

  int getPlayerScore(String username) {
    final answers = username == player1Username ? player1Answers : player2Answers;
    int score = 0;
    answers.forEach((questionId, answer) {
      if (answer.isCorrect) {
        score += answer.timeBonus; // Bonus for speed
      }
    });
    return score;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'player1Username': player1Username,
      'player2Username': player2Username,
      'startTime': startTime.toIso8601String(),
      'questions': questions.map((q) => q.toJson()).toList(),
      'player1Answers': player1Answers.map((k, v) => MapEntry(k, v.toJson())),
      'player2Answers': player2Answers.map((k, v) => MapEntry(k, v.toJson())),
      'winner': winner,
      'isFinished': isFinished,
    };
  }
}

class BattleQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  BattleQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
    };
  }
}

class BattleAnswer {
  final int selectedIndex;
  final bool isCorrect;
  final int timeBonus; // Points based on speed (0-100)
  final DateTime answeredAt;

  BattleAnswer({
    required this.selectedIndex,
    required this.isCorrect,
    this.timeBonus = 0,
    required this.answeredAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'selectedIndex': selectedIndex,
      'isCorrect': isCorrect,
      'timeBonus': timeBonus,
      'answeredAt': answeredAt.toIso8601String(),
    };
  }
}

