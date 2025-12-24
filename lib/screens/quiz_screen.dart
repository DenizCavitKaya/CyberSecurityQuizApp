import 'package:flutter/material.dart';
import '../models/question.dart';
import '../models/shuffled_question.dart';
import '../models/user_progress.dart';
import '../models/quiz_topic.dart';
import '../data/cybersecurity_questions.dart';
import '../data/terminal_questions.dart';
import '../data/browser_penetration_questions.dart';
import '../services/user_service.dart';
import '../services/localization_service.dart';
import '../services/achievements_service.dart';
import '../services/category_progress_service.dart';
import '../services/streak_service.dart';

class QuizScreen extends StatefulWidget {
  final QuizTopic topic;
  final int level; // Level from 1 to 10

  const QuizScreen({
    super.key,
    required this.topic,
    required this.level,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final UserService _userService = UserService();
  final CategoryProgressService _categoryProgressService = CategoryProgressService();
  final StreakService _streakService = StreakService();
  final List<String> _answeredQuestionIds = [];
  ShuffledQuestion? _currentQuestion;
  int? _selectedAnswerIndex;
  bool _showResult = false;
  bool _isCorrect = false;
  int _questionsAnswered = 0;
  int _correctAnswers = 0;
  UserProgress? _userProgress;
  int _currentCategoryLevel = 1;

  @override
  void initState() {
    super.initState();
    _loadUserProgress();
    _loadNextQuestion();
    _updateStreak();
  }

  Future<void> _updateStreak() async {
    await _streakService.updateStreak();
  }

  Future<void> _loadUserProgress() async {
    final progress = await _userService.getUserProgress();
    final categoryProgress = await _categoryProgressService.getCategoryProgress(widget.topic);
    setState(() {
      _userProgress = progress;
      _currentCategoryLevel = categoryProgress.level;
    });
  }

  void _loadNextQuestion() {
    Question? question;
    
    switch (widget.topic) {
      case QuizTopic.cybersecurityTools:
        question = CybersecurityQuestions.getRandomQuestion(
          widget.level,
          _answeredQuestionIds,
        );
        break;
      case QuizTopic.terminalCommands:
        question = TerminalQuestions.getRandomQuestion(
          widget.level,
          _answeredQuestionIds,
        );
        break;
      case QuizTopic.browserPenetration:
        question = BrowserPenetrationQuestions.getRandomQuestion(
          widget.level,
          _answeredQuestionIds,
        );
        break;
    }

    if (question != null) {
      setState(() {
        _currentQuestion = ShuffledQuestion.fromQuestion(question!);
        _selectedAnswerIndex = null;
        _showResult = false;
      });
    }
  }

  Future<void> _selectAnswer(int index) async {
    if (_showResult || _currentQuestion == null) return;

    setState(() {
      _selectedAnswerIndex = index;
      _isCorrect = _currentQuestion!.isCorrect(index);
      _showResult = true;
      _questionsAnswered++;
      if (_isCorrect) {
        _correctAnswers++;
      }
    });

    // Add to answered list
    _answeredQuestionIds.add(_currentQuestion!.originalQuestion.id);

    // Update category progress (category-based leveling)
    final oldCategoryLevel = _currentCategoryLevel;
    final updatedCategoryProgress = await _categoryProgressService.updateCategoryProgress(
      widget.topic,
      _isCorrect,
    );
    
    setState(() {
      _currentCategoryLevel = updatedCategoryProgress.level;
    });

    // Check if category leveled up
    if (updatedCategoryProgress.level > oldCategoryLevel) {
      _showCategoryLevelUpDialog(updatedCategoryProgress.level);
    }

    // Also award global XP for achievements/leaderboard
    final baseXP = widget.level * 10;
    final xpGained = _isCorrect ? baseXP * 2 : baseXP;
    final updatedProgress = await _userService.addExperience(xpGained, _isCorrect);
    
    setState(() {
      _userProgress = updatedProgress;
    });
    
    // Check for achievements
    final achievementsService = AchievementsService();
    final newAchievements = await achievementsService.checkAchievements(updatedProgress);
    // Note: Achievements will be shown via the main layout screen's notification system
  }

  void _showCategoryLevelUpDialog(int newLevel) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Colors.amber, width: 2),
        ),
        title: Row(
          children: [
            const Text('🎉', style: TextStyle(fontSize: 32)),
            const SizedBox(width: 8),
            Text(
              LocalizationService.get('level_up'),
              style: const TextStyle(
                color: Colors.amber,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('✨', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 8),
            Text(
              '${LocalizationService.get('congratulations')}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${LocalizationService.get('category_level')} $newLevel! 🚀',
              style: const TextStyle(
                color: Colors.amber,
                fontSize: 16,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              '${LocalizationService.get('next_question')} ➡️',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _continueQuiz() {
    if (_questionsAnswered >= 10) {
      _finishQuiz();
    } else {
      _loadNextQuestion();
    }
  }

  void _finishQuiz() {
    Navigator.pop(context, true);
  }

  String _getDifficultyLabel() {
    return 'LEVEL ${widget.level}';
  }

  Color _getDifficultyColor() {
    return Colors.black; // Matte black for all levels
  }

  @override
  Widget build(BuildContext context) {
    if (_currentQuestion == null) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: _finishQuiz,
        ),
        title: Row(
          children: [
            Text(
              LocalizationService.get('quiz'),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _getDifficultyLabel(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Container(
        color: Colors.black,
        child: SafeArea(
          child: Column(
            children: [
              // Progress indicator
              Container(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child:                       LinearProgressIndicator(
                        value: _questionsAnswered / 10.0,
                        backgroundColor: Colors.white.withOpacity(0.1),
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Row(
                      children: [
                        const Text('📊', style: TextStyle(fontSize: 16)),
                        const SizedBox(width: 4),
                        Text(
                          '$_questionsAnswered/10',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Question Card
              Expanded(
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOut,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.scale(
                        scale: 0.9 + (0.1 * value),
                        child: child,
                      ),
                    );
                  },
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          border: Border.all(color: Colors.white, width: 1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${_currentQuestion!.originalQuestion.category} 📚',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Question text
                      Text(
                        '❓ ${_currentQuestion!.originalQuestion.question}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          height: 1.3,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Answer options
                      ...List.generate(
                        _currentQuestion!.shuffledOptions.length,
                        (index) => _buildAnswerOption(index),
                      ),

                      const SizedBox(height: 24),

                      // Result explanation
                      if (_showResult)
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: 1.0),
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.elasticOut,
                          builder: (context, value, child) {
                            return Transform.scale(
                              scale: value,
                              child: Opacity(
                                opacity: value,
                                child: child,
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: _isCorrect
                                  ? Colors.white.withOpacity(0.1)
                                  : Colors.red.withOpacity(0.2),
                              border: Border.all(
                                color: _isCorrect
                                    ? Colors.white
                                    : Colors.red,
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
                                      _isCorrect ? '✅' : '❌',
                                      style: const TextStyle(fontSize: 24),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      _isCorrect 
                                          ? '${LocalizationService.get('correct')} 🎉' 
                                          : '${LocalizationService.get('incorrect')} 😔',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: _isCorrect
                                            ? Colors.white
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '💡 ${_currentQuestion!.originalQuestion.explanation}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white.withOpacity(0.7),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                      const SizedBox(height: 24),

                      // Continue/Finish buttons
                      if (_showResult)
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _continueQuiz,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: const BorderSide(color: Colors.white, width: 2),
                              ),
                            ),
                            child: Text(
                              _questionsAnswered >= 10
                                  ? '${LocalizationService.get('finish_quiz')} 🏁'
                                  : '${LocalizationService.get('next_question')} ➡️',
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnswerOption(int index) {
    final isSelected = _selectedAnswerIndex == index;
    final isCorrect = _currentQuestion!.correctAnswerIndex == index;
    Color? backgroundColor;
    Color? textColor;
    IconData? icon;

    if (_showResult) {
      if (isCorrect) {
        backgroundColor = Colors.white.withOpacity(0.1);
        textColor = Colors.white;
        icon = Icons.check_circle;
      } else if (isSelected && !isCorrect) {
        backgroundColor = Colors.red.withOpacity(0.2);
        textColor = Colors.red;
        icon = Icons.cancel;
      } else {
        backgroundColor = Colors.black;
        textColor = Colors.white.withOpacity(0.5);
      }
    } else {
      backgroundColor = isSelected
          ? Colors.white.withOpacity(0.1)
          : Colors.black;
      textColor = isSelected
          ? Colors.white
          : Colors.white.withOpacity(0.8);
    }

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: InkWell(
          onTap: () => _selectAnswer(index),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? Colors.white
                    : Colors.white.withOpacity(0.5),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _currentQuestion!.shuffledOptions[index],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                      color: textColor,
                    ),
                  ),
                ),
                if (icon != null) ...[
                  const SizedBox(width: 8),
                  Icon(icon, color: textColor, size: 24),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
