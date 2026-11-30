import 'package:flutter/material.dart';

/// A bell icon with a small red counter badge in the top-right corner.
class NotificationBadge extends StatelessWidget {
  const NotificationBadge({
    super.key,
    this.count = 0,
    this.icon = Icons.notifications_none_rounded,
    this.onTap,
  });

  final int count;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      child: SizedBox(
        width: 48,
        height: 48,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Icon(icon, size: 32, color: const Color(0xFF1B2733)),
            // Hide the badge when there is nothing to show.
            if (count > 0)
              Positioned(
                top: 2,
                right: 0,
                child: Container(
                  constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD32F2F),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Text(
                    count > 99 ? '99+' : '$count',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Usage:
// NotificationBadge(count: 3, onTap: () {})
