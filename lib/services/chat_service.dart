import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_message.dart';

class ChatService {
  static const String _chatKey = 'global_chat';
  static const int _maxMessages = 100; // Keep last 100 messages

  // Send a message
  Future<void> sendMessage(String username, String message) async {
    if (message.trim().isEmpty) return;

    final chatMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: username,
      message: message.trim(),
      timestamp: DateTime.now(),
    );

    final messages = await getMessages();
    messages.add(chatMessage);

    // Keep only last N messages
    if (messages.length > _maxMessages) {
      messages.removeRange(0, messages.length - _maxMessages);
    }

    await _saveMessages(messages);
  }

  // Get all messages
  Future<List<ChatMessage>> getMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final messagesJson = prefs.getString(_chatKey);
    
    if (messagesJson == null) return [];
    
    try {
      final List<dynamic> decoded = json.decode(messagesJson);
      return decoded.map((e) => ChatMessage.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> _saveMessages(List<ChatMessage> messages) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _chatKey,
      json.encode(messages.map((m) => m.toJson()).toList()),
    );
  }

  // Clear all messages (admin function)
  Future<void> clearMessages() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_chatKey);
  }
}




