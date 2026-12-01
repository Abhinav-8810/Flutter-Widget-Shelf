import 'package:flutter/material.dart';

/// A round floating action button with a gradient background and an icon.
class GradientIconFab extends StatelessWidget {
  const GradientIconFab({
    super.key,
    required this.onPressed,
    this.icon = Icons.add_rounded,
    this.size = 64,
    this.colors = const [Color(0xFF7C4DFF), Color(0xFF42A5F5)],
  });

  final VoidCallback onPressed;
  final IconData icon;
  final double size;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.first.withValues(alpha: 0.4),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      // Material + InkWell give the ripple effect on top of the gradient.
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Icon(icon, color: Colors.white, size: size * 0.45),
        ),
      ),
    );
  }
}

// Usage:
// GradientIconFab(icon: Icons.add_rounded, onPressed: () {})
