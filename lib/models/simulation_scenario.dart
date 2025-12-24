enum SimulationType {
  firewallRule,
  weakPassword,
  phishingEmail,
  wifiConfiguration,
}

class SimulationScenario {
  final String id;
  final SimulationType type;
  final String title;
  final String description;
  final Map<String, dynamic> scenarioData;
  final List<String> options;
  final int correctAnswerIndex;
  final String explanation;
  final int xpReward;

  SimulationScenario({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.scenarioData,
    required this.options,
    required this.correctAnswerIndex,
    required this.explanation,
    this.xpReward = 75,
  });

  bool isCorrect(int selectedIndex) {
    return selectedIndex == correctAnswerIndex;
  }
}

