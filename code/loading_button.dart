import 'package:flutter/material.dart';

/// A button that swaps its label for a spinner and "Please wait" while loading.
class LoadingButton extends StatelessWidget {
  const LoadingButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.color = const Color(0xFF1976D2),
  });

  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      // A null callback disables the button while loading.
      onPressed: isLoading ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        disabledBackgroundColor: color.withValues(alpha: 0.8),
        disabledForegroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      child: isLoading
          ? const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 12),
                Text('Please wait'),
              ],
            )
          : Text(label),
    );
  }
}

// Usage:
// LoadingButton(label: 'Submit', isLoading: true, onPressed: () {})
