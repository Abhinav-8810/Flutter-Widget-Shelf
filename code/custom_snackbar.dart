import 'package:flutter/material.dart';

/// A dark floating bar with a message and an action button.
class CustomSnackbar extends StatelessWidget {
  const CustomSnackbar({
    super.key,
    this.message = 'Item added to cart',
    this.actionLabel = 'UNDO',
    this.onAction,
  });

  final String message;
  final String actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF111827),
      elevation: 6,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
        child: Row(
          children: [
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
            TextButton(
              onPressed: onAction,
              child: Text(
                actionLabel,
                style: const TextStyle(
                  color: Color(0xFF42A5F5),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shows the snackbar at the bottom of the current Scaffold.
void showCustomSnackbar(
  BuildContext context, {
  String message = 'Item added to cart',
  VoidCallback? onUndo,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      elevation: 0,
      padding: EdgeInsets.zero,
      content: CustomSnackbar(
        message: message,
        onAction: () {
          onUndo?.call();
          messenger.hideCurrentSnackBar();
        },
      ),
    ),
  );
}

// Usage:
// showCustomSnackbar(context, onUndo: () {});
// CustomSnackbar(message: 'Saved', actionLabel: 'UNDO', onAction: () {})
