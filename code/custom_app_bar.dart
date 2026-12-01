import 'package:flutter/material.dart';

/// App bar with back arrow, title, two action icons and a soft shadow.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.onBack,
    this.onSearch,
    this.onNotifications,
  });

  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onSearch;
  final VoidCallback? onNotifications;

  // Tells Scaffold how tall this app bar is.
  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 4,
      shadowColor: Colors.black.withValues(alpha: 0.18),
      child: SizedBox(
        height: 60,
        child: Row(
          children: [
            const SizedBox(width: 4),
            IconButton(
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back_rounded),
              color: const Color(0xFF111827),
            ),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                ),
              ),
            ),
            IconButton(
              onPressed: onSearch,
              icon: const Icon(Icons.search_rounded),
              color: const Color(0xFF1B2733),
            ),
            IconButton(
              onPressed: onNotifications,
              icon: const Icon(Icons.notifications_none_rounded),
              color: const Color(0xFF1B2733),
            ),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}

// Usage:
// Scaffold(appBar: CustomAppBar(title: 'Orders', onBack: () => Navigator.pop(context)))
