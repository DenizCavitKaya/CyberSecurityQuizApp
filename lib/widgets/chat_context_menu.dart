import 'package:flutter/material.dart';
import '../services/localization_service.dart';
import '../services/user_service.dart';
import '../services/friends_service.dart';

class ChatContextMenu extends StatelessWidget {
  final String username;
  final Offset position;
  final VoidCallback onClose;
  final FriendsService friendsService;
  final UserService userService;

  const ChatContextMenu({
    super.key,
    required this.username,
    required this.position,
    required this.onClose,
    required this.friendsService,
    required this.userService,
  });

  Future<void> _viewProfile(BuildContext context) async {
    onClose();
    // Show profile dialog
    final progress = await userService.getUserProgressByUsername(username);
    if (progress != null && context.mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.black,
          title: Text(
            username.toUpperCase(),
            style: const TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow('Level', '${progress.level}'),
              _buildInfoRow('Gold', '${progress.gold}'),
              _buildInfoRow('Experience', '${progress.experience} XP'),
              _buildInfoRow('Questions Answered', '${progress.totalQuestionsAnswered}'),
              _buildInfoRow('Correct Answers', '${progress.correctAnswers}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                LocalizationService.get('close'),
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Future<void> _addAsFriend() async {
    await friendsService.addFriend(username);
    onClose();
  }


  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: position.dx,
      top: position.dy,
      child: Material(
        color: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey[900],
            border: Border.all(color: Colors.white, width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildMenuItem(
                icon: Icons.person,
                emoji: '👤',
                label: LocalizationService.get('view_profile'),
                onTap: () => _viewProfile(context),
              ),
              Divider(color: Colors.white.withOpacity(0.2), height: 1),
              _buildMenuItem(
                icon: Icons.person_add,
                emoji: '➕',
                label: LocalizationService.get('add_as_friend'),
                onTap: _addAsFriend,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    String? emoji,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (emoji != null) ...[
              Text(emoji, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
            ],
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

