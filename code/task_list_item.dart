import 'package:flutter/material.dart';

/// A to-do row: checkbox, title (struck through when done) and a due date chip.
class TaskListItem extends StatelessWidget {
  const TaskListItem({
    super.key,
    required this.title,
    required this.dueDate,
    this.isDone = false,
    this.onChanged,
  });

  final String title;
  final String dueDate;
  final bool isDone;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      leading: Checkbox(
        value: isDone,
        onChanged: onChanged == null ? null : (v) => onChanged!(v ?? false),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          // Done tasks look faded and crossed out
          decoration: isDone ? TextDecoration.lineThrough : null,
          color: isDone ? const Color(0xFF6B7A89) : const Color(0xFF1B2733),
        ),
      ),
      trailing: Chip(
        visualDensity: VisualDensity.compact,
        avatar: const Icon(Icons.event, size: 16),
        label: Text(dueDate, style: const TextStyle(fontSize: 12)),
        backgroundColor: const Color(0xFFECEFF3),
        side: BorderSide.none,
      ),
    );
  }
}

// Usage:
// TaskListItem(
//   title: 'Submit assignment',
//   dueDate: 'Today',
//   isDone: false,
//   onChanged: (value) {},
// )
