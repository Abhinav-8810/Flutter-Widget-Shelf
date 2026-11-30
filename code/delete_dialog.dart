import 'package:flutter/material.dart';

/// A warning dialog for destructive actions, with a red delete button.
class DeleteDialog extends StatelessWidget {
  const DeleteDialog({
    super.key,
    this.title = 'Delete this item?',
    this.message = 'This action cannot be undone.',
    this.onCancel,
    this.onDelete,
  });

  final String title;
  final String message;
  final VoidCallback? onCancel;
  final VoidCallback? onDelete;

  static const Color _danger = Color(0xFFD32F2F);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      icon: const Icon(Icons.warning_amber_rounded, color: _danger, size: 40),
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Color(0xFF1B2733), fontSize: 22),
      ),
      content: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Color(0xFF6B7A89), fontSize: 14),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          onPressed: onCancel,
          child: const Text('Cancel', style: TextStyle(color: Color(0xFF6B7A89))),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: _danger),
          onPressed: onDelete,
          child: const Text('Delete'),
        ),
      ],
    );
  }
}

/// Shows the dialog and returns true if the user chose Delete.
Future<bool?> showDeleteDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => DeleteDialog(
      onCancel: () => Navigator.pop(ctx, false),
      onDelete: () => Navigator.pop(ctx, true),
    ),
  );
}

// Usage:
// final deleted = await showDeleteDialog(context);
// DeleteDialog(onDelete: () {}, onCancel: () {})
