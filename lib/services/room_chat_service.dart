import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_message.dart';

class RoomChatService {
  static const int _maxMessages = 100;

  String _getRoomKey(String roomId) {
    return 'room_chat_$roomId';
  }

  // Send a message to a room
  Future<void> sendMessage(String roomId, String username, String message) async {
    if (message.trim().isEmpty) return;

    final chatMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: username,
      message: message.trim(),
      timestamp: DateTime.now(),
    );

    final messages = await getMessages(roomId);
    messages.add(chatMessage);

    // Keep only last N messages
    if (messages.length > _maxMessages) {
      messages.removeRange(0, messages.length - _maxMessages);
    }

    await _saveMessages(roomId, messages);
  }

  // Get messages for a room
  Future<List<ChatMessage>> getMessages(String roomId) async {
    final prefs = await SharedPreferences.getInstance();
    final messagesJson = prefs.getString(_getRoomKey(roomId));
    
    if (messagesJson == null) return [];
    
    try {
      final List<dynamic> decoded = json.decode(messagesJson);
      return decoded.map((e) => ChatMessage.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> _saveMessages(String roomId, List<ChatMessage> messages) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _getRoomKey(roomId),
      json.encode(messages.map((m) => m.toJson()).toList()),
    );
  }
}

