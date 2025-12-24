import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/category_progress.dart';
import '../models/quiz_topic.dart';

class CategoryProgressService {
  static const String _categoryProgressKey = 'category_progress';

  String _getCategoryId(QuizTopic topic) {
    switch (topic) {
      case QuizTopic.cybersecurityTools:
        return 'cybersecurity_tools';
      case QuizTopic.terminalCommands:
        return 'terminal_commands';
      case QuizTopic.browserPenetration:
        return 'browser_penetration';
    }
  }

  // Get progress for a category
  Future<CategoryProgress> getCategoryProgress(QuizTopic topic) async {
    final currentUsername = await _getCurrentUsername();
    if (currentUsername == null) {
      return CategoryProgress(categoryId: _getCategoryId(topic));
    }

    final prefs = await SharedPreferences.getInstance();
    final progressJson = prefs.getString('${_categoryProgressKey}_${currentUsername}');
    
    if (progressJson == null) {
      return CategoryProgress(categoryId: _getCategoryId(topic));
    }

    try {
      final Map<String, dynamic> decoded = json.decode(progressJson);
      final categoryId = _getCategoryId(topic);
      final categoryData = decoded[categoryId];
      
      if (categoryData != null) {
        return CategoryProgress.fromJson(categoryData);
      }
    } catch (e) {
      // Error parsing, return default
    }

    return CategoryProgress(categoryId: _getCategoryId(topic));
  }

  // Update category progress after answering a question
  Future<CategoryProgress> updateCategoryProgress(
    QuizTopic topic,
    bool isCorrect,
  ) async {
    final currentUsername = await _getCurrentUsername();
    if (currentUsername == null) {
      return CategoryProgress(categoryId: _getCategoryId(topic));
    }

    final progress = await getCategoryProgress(topic);
    final updatedProgress = progress.copyWith(
      correctAnswers: progress.correctAnswers + (isCorrect ? 1 : 0),
      totalAnswers: progress.totalAnswers + 1,
    );

    // Update level based on correct answers
    final newLevel = updatedProgress.calculatedLevel;
    final finalProgress = updatedProgress.copyWith(level: newLevel);

    // Save to storage
    final prefs = await SharedPreferences.getInstance();
    final progressJson = prefs.getString('${_categoryProgressKey}_${currentUsername}');
    
    Map<String, dynamic> allProgress = {};
    if (progressJson != null) {
      try {
        allProgress = json.decode(progressJson) as Map<String, dynamic>;
      } catch (e) {
        // Error parsing, start fresh
      }
    }

    allProgress[_getCategoryId(topic)] = finalProgress.toJson();
    await prefs.setString(
      '${_categoryProgressKey}_${currentUsername}',
      json.encode(allProgress),
    );

    return finalProgress;
  }

  // Get all category progress
  Future<Map<String, CategoryProgress>> getAllCategoryProgress() async {
    final currentUsername = await _getCurrentUsername();
    if (currentUsername == null) return {};

    final prefs = await SharedPreferences.getInstance();
    final progressJson = prefs.getString('${_categoryProgressKey}_${currentUsername}');
    
    if (progressJson == null) return {};

    try {
      final Map<String, dynamic> decoded = json.decode(progressJson);
      return decoded.map((key, value) => MapEntry(
        key,
        CategoryProgress.fromJson(value as Map<String, dynamic>),
      ));
    } catch (e) {
      return {};
    }
  }

  Future<String?> _getCurrentUsername() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('current_user');
    if (userJson == null) return null;
    
    try {
      final userData = json.decode(userJson) as Map<String, dynamic>;
      return userData['username'] as String?;
    } catch (e) {
      return null;
    }
  }
}

