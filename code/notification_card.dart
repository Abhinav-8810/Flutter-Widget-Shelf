import 'package:flutter/material.dart';

/// A notification card with a round icon, title, message and time stamp.
class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.title,
    required this.message,
    required this.time,
    this.icon = Icons.notifications_outlined,
  });

  final String title;
  final String message;
  final String time; // e.g. '2m ago'
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD5DDE5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Round icon badge
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF1976D2).withValues(alpha: 0.12),
            ),
            child: Icon(icon, color: const Color(0xFF1976D2), size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Color(0xFF1B2733),
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: const TextStyle(color: Color(0xFF6B7A89), fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  message,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF6B7A89), fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Usage:
// NotificationCard(title: 'Order shipped', message: 'Your order #4821 is out for delivery.', time: '2m ago')
