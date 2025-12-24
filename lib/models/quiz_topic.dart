enum QuizTopic {
  cybersecurityTools,
  terminalCommands,
  browserPenetration,
}

// Difficulty levels now range from 1 to 10
// Level 1 = easiest, Level 10 = hardest

class TopicInfo {
  final QuizTopic topic;
  final String name;
  final String description;
  final String icon;

  TopicInfo({
    required this.topic,
    required this.name,
    required this.description,
    required this.icon,
  });

  static TopicInfo getTopicInfo(QuizTopic topic) {
    switch (topic) {
      case QuizTopic.cybersecurityTools:
        return TopicInfo(
          topic: QuizTopic.cybersecurityTools,
          name: 'Cybersecurity Tools',
          description: 'Learn about penetration testing and security tools',
          icon: '🛡️',
        );
      case QuizTopic.terminalCommands:
        return TopicInfo(
          topic: QuizTopic.terminalCommands,
          name: 'Terminal Commands',
          description: 'Master Linux terminal commands',
          icon: '💻',
        );
      case QuizTopic.browserPenetration:
        return TopicInfo(
          topic: QuizTopic.browserPenetration,
          name: 'Browser Penetration Testing',
          description: 'Learn browser security and penetration testing',
          icon: '🌐',
        );
    }
  }
}

