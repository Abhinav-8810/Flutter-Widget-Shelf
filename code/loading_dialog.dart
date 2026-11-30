import 'package:flutter/material.dart';

/// A small white rounded box with a spinner and a message.
class LoadingDialog extends StatelessWidget {
  const LoadingDialog({super.key, this.message = 'Loading...'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 32,
              height: 32,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(width: 20),
            Text(
              message,
              style: const TextStyle(color: Color(0xFF1B2733), fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shows the dialog. Close it later with Navigator.pop(context).
Future<void> showLoadingDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => const PopScope(
      canPop: false, // block the back button while loading
      child: LoadingDialog(),
    ),
  );
}

// Usage:
// showLoadingDialog(context);
// await doWork();
// Navigator.pop(context);
// LoadingDialog(message: 'Please wait...')
