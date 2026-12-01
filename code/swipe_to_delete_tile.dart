import 'package:flutter/material.dart';

/// A list tile that can be swiped left to reveal a red delete area.
class SwipeToDeleteTile extends StatelessWidget {
  const SwipeToDeleteTile({
    super.key,
    required this.id,
    required this.title,
    this.subtitle,
    required this.onDelete,
  });

  final String id;
  final String title;
  final String? subtitle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      // Shown behind the tile while it slides
      background: Container(
        color: const Color(0xFFD32F2F),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete, color: Colors.white),
            SizedBox(width: 6),
            Text(
              'Delete',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
      child: Container(
        color: Colors.white,
        child: ListTile(
          leading: const CircleAvatar(child: Icon(Icons.description)),
          title: Text(title),
          subtitle: subtitle == null ? null : Text(subtitle!),
        ),
      ),
    );
  }
}

// Usage:
// SwipeToDeleteTile(
//   id: 'note-1',
//   title: 'Meeting notes',
//   onDelete: () {},
// )
