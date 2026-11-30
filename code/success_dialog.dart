import 'package:flutter/material.dart';

/// A friendly confirmation dialog with a green check circle.
class SuccessDialog extends StatelessWidget {
  const SuccessDialog({
    super.key,
    this.title = 'Payment done',
    this.message = 'Your payment of ₹499 was successful.',
    this.buttonText = 'Done',
    this.onDone,
  });

  final String title;
  final String message;
  final String buttonText;
  final VoidCallback? onDone;

  static const Color _success = Color(0xFF1E9E4E);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Green circle with a white check mark
            const CircleAvatar(
              radius: 30,
              backgroundColor: _success,
              child: Icon(Icons.check_rounded, color: Colors.white, size: 36),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF1B2733),
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF6B7A89), fontSize: 14),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: _success),
                onPressed: onDone,
                child: Text(buttonText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shows the success dialog; Done closes it.
Future<void> showSuccessDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => SuccessDialog(onDone: () => Navigator.pop(ctx)),
  );
}

// Usage:
// await showSuccessDialog(context);
// SuccessDialog(onDone: () {})
