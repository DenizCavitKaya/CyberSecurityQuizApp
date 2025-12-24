class LearningPath {
  final String id;
  final String name;
  final String description;
  final String icon;
  final List<PathNode> nodes;
  final int totalXP;

  LearningPath({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.nodes,
    this.totalXP = 0,
  });

  static List<LearningPath> getAllPaths() {
    return [
      LearningPath(
        id: 'linux',
        name: 'Linux Path',
        description: 'Master Linux commands and shell scripting',
        icon: '🐧',
        nodes: [
          PathNode(
            id: 'linux_basic',
            name: 'Basic Commands',
            description: 'Learn fundamental Linux commands',
            requiredXP: 0,
            unlocked: true,
          ),
          PathNode(
            id: 'linux_intermediate',
            name: 'Intermediate Commands',
            description: 'Advanced command-line operations',
            requiredXP: 500,
            unlocked: false,
          ),
          PathNode(
            id: 'linux_scripting',
            name: 'Shell Scripting Basics',
            description: 'Introduction to bash scripting',
            requiredXP: 1500,
            unlocked: false,
          ),
        ],
      ),
      LearningPath(
        id: 'web_security',
        name: 'Web Security Path',
        description: 'Learn web application security',
        icon: '🌐',
        nodes: [
          PathNode(
            id: 'web_fundamentals',
            name: 'Web Security Fundamentals',
            description: 'Understanding web vulnerabilities',
            requiredXP: 0,
            unlocked: true,
          ),
          PathNode(
            id: 'web_sql',
            name: 'SQL Injection',
            description: 'Learn SQL injection attacks and defenses',
            requiredXP: 800,
            unlocked: false,
          ),
          PathNode(
            id: 'web_xss',
            name: 'XSS Attacks',
            description: 'Cross-Site Scripting vulnerabilities',
            requiredXP: 2000,
            unlocked: false,
          ),
          PathNode(
            id: 'web_csrf',
            name: 'CSRF Defense',
            description: 'Protecting against CSRF attacks',
            requiredXP: 3500,
            unlocked: false,
          ),
        ],
      ),
      LearningPath(
        id: 'network_security',
        name: 'Network Security Path',
        description: 'Network security and analysis',
        icon: '📡',
        nodes: [
          PathNode(
            id: 'network_packets',
            name: 'Packet Analysis',
            description: 'Understanding network packets',
            requiredXP: 0,
            unlocked: true,
          ),
          PathNode(
            id: 'network_mitm',
            name: 'MITM Theory',
            description: 'Man-in-the-Middle attack concepts',
            requiredXP: 1000,
            unlocked: false,
          ),
          PathNode(
            id: 'network_config',
            name: 'Secure Configuration',
            description: 'Configuring secure networks',
            requiredXP: 2500,
            unlocked: false,
          ),
        ],
      ),
    ];
  }
}

class PathNode {
  final String id;
  final String name;
  final String description;
  final int requiredXP;
  final bool unlocked;

  PathNode({
    required this.id,
    required this.name,
    required this.description,
    required this.requiredXP,
    this.unlocked = false,
  });
}

