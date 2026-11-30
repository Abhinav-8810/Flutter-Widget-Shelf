import 'package:flutter/material.dart';

/// A simple dialog that asks the user to confirm or cancel an action.
class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    super.key,
    this.title = 'Confirm action',
    this.message = 'Are you sure you want to continue?',
    this.cancelText = 'Cancel',
    this.confirmText = 'Confirm',
    this.onCancel,
    this.onConfirm,
  });

  final String title;
  final String message;
  final String cancelText;
  final String confirmText;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;

  static const Color _blue = Color(0xFF1976D2);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: Text(
        title,
        style: const TextStyle(color: Color(0xFF1B2733), fontSize: 22),
      ),
      content: Text(
        message,
        style: const TextStyle(color: Color(0xFF6B7A89), fontSize: 14),
      ),
      actions: [
        TextButton(
          onPressed: onCancel,
          child: Text(cancelText, style: const TextStyle(color: _blue)),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: _blue),
          onPressed: onConfirm,
          child: Text(confirmText),
        ),
      ],
    );
  }
}

/// Shows the dialog and returns true (confirm) or false (cancel).
Future<bool?> showConfirmDialog(
  BuildContext context, {
  String title = 'Confirm action',
  String message = 'Are you sure you want to continue?',
}) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => ConfirmDialog(
      title: title,
      message: message,
      onCancel: () => Navigator.pop(ctx, false),
      onConfirm: () => Navigator.pop(ctx, true),
    ),
  );
}

// Usage:
// final ok = await showConfirmDialog(context, title: 'Log out?');
// ConfirmDialog(onConfirm: () {}, onCancel: () {})
