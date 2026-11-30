import 'package:flutter/material.dart';

/// A chat row: avatar, name, last message, time and an unread count badge.
class ChatListItem extends StatelessWidget {
  const ChatListItem({
    super.key,
    required this.name,
    required this.lastMessage,
    required this.time,
    this.unreadCount = 0,
    this.onTap,
  });

  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hasUnread = unreadCount > 0;
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: const Color(0xFF7C4DFF),
        child: Text(
          name.isEmpty ? '?' : name[0].toUpperCase(),
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(lastMessage, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            time,
            style: TextStyle(
              fontSize: 12,
              color: hasUnread ? const Color(0xFF1976D2) : const Color(0xFF6B7A89),
            ),
          ),
          const SizedBox(height: 6),
          if (hasUnread)
            Badge(
              backgroundColor: const Color(0xFF1976D2),
              label: Text('$unreadCount'),
            ),
        ],
      ),
    );
  }
}

// Usage:
// ChatListItem(name: 'Meera', lastMessage: 'See you at 6?', time: '10:42', unreadCount: 3)
