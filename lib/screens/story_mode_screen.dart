import 'package:flutter/material.dart';
import '../models/story_adventure.dart';
import '../data/story_adventures.dart';
import '../services/user_service.dart';

class StoryModeScreen extends StatefulWidget {
  const StoryModeScreen({super.key});

  @override
  State<StoryModeScreen> createState() => _StoryModeScreenState();
}

class _StoryModeScreenState extends State<StoryModeScreen> {
  final UserService _userService = UserService();
  StoryAdventure? _currentAdventure;
  int _currentSceneIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadAdventure();
  }

  void _loadAdventure() {
    setState(() {
      _currentAdventure = StoryAdventures.getAllAdventures().first;
      _currentSceneIndex = 0;
    });
  }

  void _selectChoice(StoryChoice choice) {
    if (choice.nextSceneId == null) {
      // Adventure complete
      _loadAdventure();
      return;
    }

    final nextIndex = _currentAdventure!.scenes.indexWhere(
      (scene) => scene.id == choice.nextSceneId,
    );

    if (nextIndex != -1) {
      setState(() {
        _currentSceneIndex = nextIndex;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_currentAdventure == null) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    final scene = _currentAdventure!.scenes[_currentSceneIndex];

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('📖', style: TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              const Text(
                'Story Mode',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Story Card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          scene.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          scene.narrative,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Choices
                        ...scene.choices.map((choice) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: InkWell(
                            onTap: () => _selectChoice(choice),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.white, width: 1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  const Text('👉', style: TextStyle(fontSize: 20)),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      choice.text,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

