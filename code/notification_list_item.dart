import 'package:flutter/material.dart';

/// A notification row: unread dot, title, message and time.
class NotificationListItem extends StatelessWidget {
  const NotificationListItem({
    super.key,
    required this.title,
    required this.message,
    required this.time,
    this.isUnread = true,
    this.onTap,
  });

  final String title;
  final String message;
  final String time;
  final bool isUnread;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Blue dot only for unread items
            Container(
              width: 10,
              height: 10,
              margin: const EdgeInsets.only(top: 5, right: 12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isUnread ? const Color(0xFF1976D2) : Colors.transparent,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: isUnread ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    message,
                    style: const TextStyle(color: Color(0xFF6B7A89)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              time,
              style: const TextStyle(fontSize: 12, color: Color(0xFF6B7A89)),
            ),
          ],
        ),
      ),
    );
  }
}

// Usage:
// NotificationListItem(title: 'Order shipped', message: 'Arrives tomorrow', time: '2m')
