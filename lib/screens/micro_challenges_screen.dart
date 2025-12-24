import 'package:flutter/material.dart';
import '../models/micro_challenge.dart';
import '../data/micro_challenges.dart';
import '../services/user_service.dart';
import '../services/streak_service.dart';
import '../services/localization_service.dart';

class MicroChallengesScreen extends StatefulWidget {
  const MicroChallengesScreen({super.key});

  @override
  State<MicroChallengesScreen> createState() => _MicroChallengesScreenState();
}

class _MicroChallengesScreenState extends State<MicroChallengesScreen> {
  final UserService _userService = UserService();
  final StreakService _streakService = StreakService();
  MicroChallenge? _currentChallenge;
  int? _selectedAnswer;
  bool _showResult = false;
  bool _isCorrect = false;

  @override
  void initState() {
    super.initState();
    _loadRandomChallenge();
  }

  void _loadRandomChallenge() {
    setState(() {
      _currentChallenge = MicroChallenges.getRandomChallenge();
      _selectedAnswer = null;
      _showResult = false;
    });
  }

  Future<void> _submitAnswer(int index) async {
    if (_showResult || _currentChallenge == null) return;

    final isCorrect = _currentChallenge!.isCorrect(index);
    setState(() {
      _selectedAnswer = index;
      _showResult = true;
      _isCorrect = isCorrect;
    });

    if (isCorrect) {
      await _userService.addExperience(_currentChallenge!.xpReward, true);
      await _streakService.updateStreak();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Correct! +${_currentChallenge!.xpReward} XP 🎉'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_currentChallenge == null) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('⚡', style: TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              const Text(
                'Micro Challenges',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '30-second CTF-style challenges 🎯',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Challenge Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              _getChallengeIcon(_currentChallenge!.type),
                              style: const TextStyle(fontSize: 24),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _currentChallenge!.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _currentChallenge!.description,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Challenge-specific content
                        _buildChallengeContent(_currentChallenge!),
                        const SizedBox(height: 24),
                        // Answer options
                        ...List.generate(
                          _currentChallenge!.options.length,
                          (index) => _buildAnswerOption(index),
                        ),
                        // Result
                        if (_showResult) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: _isCorrect
                                  ? Colors.green.withOpacity(0.2)
                                  : Colors.red.withOpacity(0.2),
                              border: Border.all(
                                color: _isCorrect ? Colors.green : Colors.red,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      _isCorrect ? '✅ Correct!' : '❌ Incorrect',
                                      style: TextStyle(
                                        color: _isCorrect ? Colors.green : Colors.red,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '💡 ${_currentChallenge!.explanation}',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Next Challenge Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _showResult ? _loadRandomChallenge : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                      ),
                      child: Text(
                        _showResult ? 'Next Challenge ➡️' : 'Select an answer',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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

  Widget _buildChallengeContent(MicroChallenge challenge) {
    switch (challenge.type) {
      case ChallengeType.logAnalysis:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            challenge.challengeData['logContent'] ?? '',
            style: const TextStyle(
              color: Colors.white,
              fontFamily: 'monospace',
              fontSize: 12,
            ),
          ),
        );
      case ChallengeType.hashIdentification:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'Hash: ${challenge.challengeData['hash']}',
            style: const TextStyle(
              color: Colors.white,
              fontFamily: 'monospace',
              fontSize: 14,
            ),
          ),
        );
      case ChallengeType.urlInspection:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'URL: ${challenge.challengeData['url']}',
            style: const TextStyle(
              color: Colors.white,
              fontFamily: 'monospace',
              fontSize: 14,
            ),
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  String _getChallengeIcon(ChallengeType type) {
    switch (type) {
      case ChallengeType.logAnalysis:
        return '📋';
      case ChallengeType.hashIdentification:
        return '🔐';
      case ChallengeType.urlInspection:
        return '🔗';
      case ChallengeType.sqlInjection:
        return '💉';
      case ChallengeType.passwordAnalysis:
        return '🔑';
      case ChallengeType.emailPhishing:
        return '📧';
      case ChallengeType.firewallConfig:
        return '🔥';
    }
  }

  Widget _buildAnswerOption(int index) {
    final isSelected = _selectedAnswer == index;
    final isCorrect = _currentChallenge!.correctAnswerIndex == index;
    Color? backgroundColor;
    Color? textColor;

    if (_showResult) {
      if (isCorrect) {
        backgroundColor = Colors.green.withOpacity(0.2);
        textColor = Colors.green;
      } else if (isSelected && !isCorrect) {
        backgroundColor = Colors.red.withOpacity(0.2);
        textColor = Colors.red;
      } else {
        backgroundColor = Colors.black;
        textColor = Colors.white.withOpacity(0.5);
      }
    } else {
      backgroundColor = isSelected
          ? Colors.white.withOpacity(0.1)
          : Colors.black;
      textColor = Colors.white;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: _showResult ? null : () => _submitAnswer(index),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.3),
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _currentChallenge!.options[index],
                  style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
              if (_showResult && isCorrect)
                const Icon(Icons.check_circle, color: Colors.green),
              if (_showResult && isSelected && !isCorrect)
                const Icon(Icons.cancel, color: Colors.red),
            ],
          ),
        ),
      ),
    );
  }
}

