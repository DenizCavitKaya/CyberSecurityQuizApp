import '../models/story_adventure.dart';

class StoryAdventures {
  static List<StoryAdventure> getAllAdventures() {
    return [
      StoryAdventure(
        id: 'intern_1',
        title: 'First Day as Security Intern',
        description: 'Start your cybersecurity career',
        icon: '👨‍💼',
        scenes: [
          StoryScene(
            id: 'scene_1',
            title: 'The Suspicious Log',
            narrative: 'You are a newly hired cybersecurity intern at a small company. On your first day, your supervisor asks you to review server log entries. One IP address looks suspicious: 192.168.1.100 has made 500 requests in the last minute, all to the /admin endpoint. What should you do?',
            choices: [
              StoryChoice(
                id: 'choice_1',
                text: 'Ignore it - probably just normal traffic',
                nextSceneId: 'scene_2_bad',
              ),
              StoryChoice(
                id: 'choice_2',
                text: 'Investigate further - check the IP and block it temporarily',
                nextSceneId: 'scene_2_good',
              ),
              StoryChoice(
                id: 'choice_3',
                text: 'Restart the server to stop the requests',
                nextSceneId: 'scene_2_bad',
              ),
            ],
            correctChoiceId: 'choice_2',
            explanation: 'Correct! Investigating suspicious activity is the right approach. Blocking the IP temporarily prevents potential damage while you investigate. Restarting the server could cause downtime, and ignoring it could lead to a security breach.',
          ),
          StoryScene(
            id: 'scene_2_good',
            title: 'Good Decision!',
            narrative: 'You blocked the suspicious IP and investigated. You discover it\'s a brute force attack attempting to access the admin panel. Your quick action prevented a potential breach. Your supervisor is impressed!',
            choices: [
              StoryChoice(
                id: 'choice_4',
                text: 'Continue your investigation',
                nextSceneId: null,
              ),
            ],
            correctChoiceId: 'choice_4',
            explanation: 'Great work! You\'ve learned the importance of monitoring and quick response to suspicious activity.',
          ),
          StoryScene(
            id: 'scene_2_bad',
            title: 'Learning Moment',
            narrative: 'Your action wasn\'t the best choice. Your supervisor explains the proper security procedures. You learn from this experience and are ready to make better decisions next time.',
            choices: [
              StoryChoice(
                id: 'choice_5',
                text: 'Try again with better knowledge',
                nextSceneId: null,
              ),
            ],
            correctChoiceId: 'choice_5',
            explanation: 'Learning from mistakes is part of the journey. Keep practicing!',
          ),
        ],
      ),
    ];
  }

  static StoryAdventure? getAdventureById(String id) {
    return getAllAdventures().firstWhere(
      (adventure) => adventure.id == id,
      orElse: () => getAllAdventures().first,
    );
  }
}

