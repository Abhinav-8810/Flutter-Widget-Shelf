import 'package:flutter/material.dart';

/// A filled button that shows an icon on the left and a text label.
class IconTextButton extends StatelessWidget {
  const IconTextButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.download_rounded,
    this.color = const Color(0xFF1976D2),
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 22),
      label: Text(label),
      style: FilledButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }
}

// Usage:
// IconTextButton(label: 'Download', icon: Icons.download_rounded, onPressed: () {})
