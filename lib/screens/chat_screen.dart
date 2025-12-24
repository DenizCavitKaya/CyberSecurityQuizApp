import 'package:flutter/material.dart';
import 'dart:io';
import '../models/chat_message.dart';
import '../services/chat_service.dart';
import '../services/user_service.dart';
import '../services/auth_service.dart';
import '../services/friends_service.dart';
import '../services/localization_service.dart';
import '../services/profile_photo_service.dart';
import '../widgets/chat_context_menu.dart';

class ChatScreen extends StatefulWidget {
  final ChatService chatService;
  final FriendsService? friendsService;
  final UserService? userService;

  const ChatScreen({
    super.key,
    required this.chatService,
    this.friendsService,
    this.userService,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();
  final FriendsService _friendsService = FriendsService();
  List<ChatMessage> _messages = [];
  String? _currentUsername;
  bool _isLoading = true;
  Offset? _contextMenuPosition;
  String? _contextMenuUsername;

  @override
  void initState() {
    super.initState();
    _loadUsername();
    _loadMessages();
    _startMessageRefresh();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadUsername() async {
    final user = await _authService.getCurrentUser();
    setState(() {
      _currentUsername = user?.username;
    });
  }

  Future<void> _loadMessages() async {
    final messages = await widget.chatService.getMessages();
    setState(() {
      _messages = messages;
      _isLoading = false;
    });
    _scrollToBottom();
  }

  void _startMessageRefresh() {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _loadMessages();
        _startMessageRefresh();
      }
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _sendMessage() async {
    if (_messageController.text.trim().isEmpty || _currentUsername == null) return;

    await widget.chatService.sendMessage(
      _currentUsername!,
      _messageController.text.trim(),
    );
    _messageController.clear();
    _loadMessages();
  }

  void _showContextMenu(Offset position, String username) {
    setState(() {
      _contextMenuPosition = position;
      _contextMenuUsername = username;
    });
  }

  void _hideContextMenu() {
    setState(() {
      _contextMenuPosition = null;
      _contextMenuUsername = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _hideContextMenu,
      child: Container(
        color: Colors.black,
        child: Stack(
          children: [
            Column(
              children: [
                // Chat header
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Text('💬', style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                      Text(
                        LocalizationService.get('global_chat'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'monospace',
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),

                // Messages area
                Expanded(
                  child: _isLoading
                      ? const Center(child: CircularProgressIndicator(color: Colors.white))
                      : _messages.isEmpty
                          ? Center(
                              child: Text(
                                LocalizationService.get('no_players'),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.5),
                                  fontFamily: 'monospace',
                                  fontSize: 14,
                                ),
                              ),
                            )
                          : ListView.builder(
                              controller: _scrollController,
                              padding: const EdgeInsets.all(8),
                              itemCount: _messages.length,
                              itemBuilder: (context, index) {
                                final message = _messages[index];
                                final isCurrentUser = message.username == _currentUsername;
                                return GestureDetector(
                                  onSecondaryTapDown: (details) {
                                    if (!isCurrentUser) {
                                      final RenderBox box = context.findRenderObject() as RenderBox;
                                      final Offset localPosition = box.globalToLocal(details.globalPosition);
                                      _showContextMenu(localPosition, message.username);
                                    }
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 8),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: isCurrentUser
                                          ? Colors.white.withOpacity(0.1)
                                          : Colors.white.withOpacity(0.05),
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.3),
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Profile Avatar
                                        FutureBuilder<String?>(
                                          future: ProfilePhotoService.getProfilePhotoPath(message.username),
                                          builder: (context, snapshot) {
                                            final photoPath = snapshot.data;
                                            final hasPhoto = photoPath != null && File(photoPath).existsSync();
                                            return Container(
                                              width: 40,
                                              height: 40,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(color: Colors.white, width: 2),
                                                color: Colors.white.withOpacity(0.1),
                                              ),
                                              child: hasPhoto
                                                  ? ClipOval(
                                                      child: Image.file(
                                                        File(photoPath!),
                                                        fit: BoxFit.cover,
                                                      ),
                                                    )
                                                  : Center(
                                                      child: Text(
                                                        message.username.isNotEmpty
                                                            ? message.username[0].toUpperCase()
                                                            : '?',
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 18,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                            );
                                          },
                                        ),
                                        const SizedBox(width: 12),
                                        // Message Content
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    '${message.username.toUpperCase()}',
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.bold,
                                                      fontFamily: 'monospace',
                                                    ),
                                                  ),
                                                  const SizedBox(width: 6),
                                                  const Text('💬', style: TextStyle(fontSize: 12)),
                                                ],
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                message.message,
                                                style: TextStyle(
                                                  color: Colors.white.withOpacity(0.9),
                                                  fontSize: 14,
                                                  fontFamily: 'monospace',
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                _formatTime(message.timestamp),
                                                style: TextStyle(
                                                  color: Colors.white.withOpacity(0.5),
                                                  fontSize: 10,
                                                  fontFamily: 'monospace',
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                ),

                // Message input
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          style: const TextStyle(color: Colors.white, fontFamily: 'monospace'),
                          decoration: InputDecoration(
                            hintText: LocalizationService.get('type_message'),
                            hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                            border: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.white),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.white),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.white, width: 2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            filled: true,
                            fillColor: Colors.black,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          onSubmitted: (_) => _sendMessage(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.send, color: Colors.white),
                        onPressed: _sendMessage,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // Context menu
            if (_contextMenuPosition != null && _contextMenuUsername != null)
              ChatContextMenu(
                username: _contextMenuUsername!,
                position: _contextMenuPosition!,
                onClose: _hideContextMenu,
                friendsService: widget.friendsService ?? _friendsService,
                userService: widget.userService ?? _userService,
              ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
    }
  }
}
