import 'question.dart';
import 'dart:math';

class ShuffledQuestion {
  final Question originalQuestion;
  final List<String> shuffledOptions;
  final int correctAnswerIndex; // Index in shuffledOptions

  ShuffledQuestion({
    required this.originalQuestion,
    required this.shuffledOptions,
    required this.correctAnswerIndex,
  });

  factory ShuffledQuestion.fromQuestion(Question question) {
    final random = Random();
    final options = List<String>.from(question.options);
    final correctAnswer = options[question.correctAnswerIndex];
    
    // Shuffle options
    options.shuffle(random);
    
    // Find new index of correct answer
    final newCorrectIndex = options.indexOf(correctAnswer);
    
    return ShuffledQuestion(
      originalQuestion: question,
      shuffledOptions: options,
      correctAnswerIndex: newCorrectIndex,
    );
  }

  bool isCorrect(int selectedIndex) {
    return selectedIndex == correctAnswerIndex;
  }
}

