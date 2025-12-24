class StoryAdventure {
  final String id;
  final String title;
  final String description;
  final String icon;
  final List<StoryScene> scenes;
  final int currentSceneIndex;

  StoryAdventure({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.scenes,
    this.currentSceneIndex = 0,
  });

  StoryScene? getCurrentScene() {
    if (currentSceneIndex >= 0 && currentSceneIndex < scenes.length) {
      return scenes[currentSceneIndex];
    }
    return null;
  }
}

class StoryScene {
  final String id;
  final String title;
  final String narrative;
  final String? imageUrl;
  final List<StoryChoice> choices;
  final String? correctChoiceId;
  final String explanation;

  StoryScene({
    required this.id,
    required this.title,
    required this.narrative,
    this.imageUrl,
    required this.choices,
    this.correctChoiceId,
    required this.explanation,
  });
}

class StoryChoice {
  final String id;
  final String text;
  final String? nextSceneId;

  StoryChoice({
    required this.id,
    required this.text,
    this.nextSceneId,
  });
}

