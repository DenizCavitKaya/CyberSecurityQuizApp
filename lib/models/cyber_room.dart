class CyberRoom {
  final String id;
  final String name;
  final String description;
  final String icon;
  final String topic;

  CyberRoom({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.topic,
  });

  static List<CyberRoom> getAllRooms() {
    return [
      CyberRoom(
        id: 'pentesting',
        name: 'Pentesting Room',
        description: 'Offensive security discussions',
        icon: '🎯',
        topic: 'Penetration Testing',
      ),
      CyberRoom(
        id: 'defensive',
        name: 'Defensive Security Room',
        description: 'SOC, blue team, and defensive strategy',
        icon: '🛡️',
        topic: 'Defensive Security',
      ),
      CyberRoom(
        id: 'linux',
        name: 'Linux & Terminal Room',
        description: 'Command-line tips and help',
        icon: '💻',
        topic: 'Linux & Terminal',
      ),
      CyberRoom(
        id: 'qa',
        name: 'Q&A Support Room',
        description: 'Beginner assistance and general learning',
        icon: '❓',
        topic: 'Q&A Support',
      ),
      CyberRoom(
        id: 'bugbounty',
        name: 'Bug Bounty Room',
        description: 'Vulnerability research and bounty discussion',
        icon: '💰',
        topic: 'Bug Bounty',
      ),
    ];
  }
}

