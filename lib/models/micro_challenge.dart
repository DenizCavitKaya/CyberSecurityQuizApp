enum ChallengeType {
  logAnalysis,
  hashIdentification,
  urlInspection,
  sqlInjection,
  passwordAnalysis,
  emailPhishing,
  firewallConfig,
}

class MicroChallenge {
  final String id;
  final ChallengeType type;
  final String title;
  final String description;
  final Map<String, dynamic> challengeData; // Type-specific data
  final List<String> options;
  final int correctAnswerIndex;
  final String explanation;
  final int xpReward;

  MicroChallenge({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.challengeData,
    required this.options,
    required this.correctAnswerIndex,
    required this.explanation,
    this.xpReward = 50,
  });

  bool isCorrect(int selectedIndex) {
    return selectedIndex == correctAnswerIndex;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.toString(),
      'title': title,
      'description': description,
      'challengeData': challengeData,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'explanation': explanation,
      'xpReward': xpReward,
    };
  }

  factory MicroChallenge.fromJson(Map<String, dynamic> json) {
    return MicroChallenge(
      id: json['id'],
      type: ChallengeType.values.firstWhere(
        (e) => e.toString() == json['type'],
        orElse: () => ChallengeType.logAnalysis,
      ),
      title: json['title'],
      description: json['description'],
      challengeData: json['challengeData'] as Map<String, dynamic>,
      options: List<String>.from(json['options']),
      correctAnswerIndex: json['correctAnswerIndex'],
      explanation: json['explanation'],
      xpReward: json['xpReward'] ?? 50,
    );
  }
}

