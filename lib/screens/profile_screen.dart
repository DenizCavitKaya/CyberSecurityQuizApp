import 'package:flutter/material.dart';
import '../models/user_progress.dart';
import '../services/user_service.dart';
import '../services/streak_service.dart';
import '../services/localization_service.dart';

class ProfileScreen extends StatefulWidget {
  final UserProgress? userProgress;
  final VoidCallback? onProgressUpdated;

  const ProfileScreen({
    super.key,
    this.userProgress,
    this.onProgressUpdated,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final StreakService _streakService = StreakService();
  int _currentStreak = 0;
  String _streakTitle = 'Beginner';
  bool _isLoadingStreak = true;

  @override
  void initState() {
    super.initState();
    _loadStreak();
  }

  Future<void> _loadStreak() async {
    final streak = await _streakService.getStreak();
    setState(() {
      _currentStreak = streak.currentStreak;
      _streakTitle = streak.currentTitle;
      _isLoadingStreak = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.userProgress == null) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    return Container(
      color: Colors.black,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.get('profile'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                _buildStatRow(LocalizationService.get('username'), widget.userProgress!.username, Icons.person),
                Divider(color: Colors.white.withOpacity(0.3)),
                _buildStatRow(LocalizationService.get('level'), '${widget.userProgress!.level}', Icons.star),
                Divider(color: Colors.white.withOpacity(0.3)),
                // Streak Display
                if (!_isLoadingStreak) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Text('🔥', style: TextStyle(fontSize: 20)),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Daily Streak',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  '$_currentStreak days - $_streakTitle',
                                  style: const TextStyle(
                                    color: Colors.amber,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Divider(color: Colors.white.withOpacity(0.3)),
                ],
                _buildStatRow(LocalizationService.get('gold'), '${widget.userProgress!.gold}', Icons.monetization_on),
                Divider(color: Colors.white.withOpacity(0.3)),
                _buildStatRow(LocalizationService.get('experience'), '${widget.userProgress!.experience} XP', Icons.trending_up),
                Divider(color: Colors.white.withOpacity(0.3)),
                _buildStatRow(LocalizationService.get('questions_answered'), '${widget.userProgress!.totalQuestionsAnswered}', Icons.quiz),
                Divider(color: Colors.white.withOpacity(0.3)),
                _buildStatRow(LocalizationService.get('correct_answers'), '${widget.userProgress!.correctAnswers}', Icons.check_circle),
                Divider(color: Colors.white.withOpacity(0.3)),
                _buildStatRow(
                  LocalizationService.get('accuracy'),
                  widget.userProgress!.totalQuestionsAnswered > 0
                      ? '${((widget.userProgress!.correctAnswers / widget.userProgress!.totalQuestionsAnswered) * 100).toStringAsFixed(0)}%'
                      : '0%',
                  Icons.percent,
                ),
                Divider(color: Colors.white.withOpacity(0.3)),
                _buildStatRow(
                  LocalizationService.get('xp_to_next'),
                  '${widget.userProgress!.experienceForNextLevel - (widget.userProgress!.experience % widget.userProgress!.experienceForNextLevel)}',
                  Icons.arrow_upward,
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 12),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}


