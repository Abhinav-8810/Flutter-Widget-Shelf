import 'package:flutter/material.dart';

/// A rounded progress bar with a percentage label on the right.
class LinearProgressBar extends StatelessWidget {
  const LinearProgressBar({
    super.key,
    required this.value,
    this.color = const Color(0xFF1976D2),
    this.height = 12,
  });

  /// Progress from 0.0 to 1.0.
  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final progress = value.clamp(0.0, 1.0).toDouble();
    final radius = BorderRadius.circular(height / 2);

    return Row(
      children: [
        Expanded(
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: const Color(0xFFECEFF3),
              borderRadius: radius,
            ),
            // The filled part is a fraction of the full track width.
            child: Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  decoration: BoxDecoration(color: color, borderRadius: radius),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          '${(progress * 100).round()}%',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1B2733),
          ),
        ),
      ],
    );
  }
}

// Usage:
// LinearProgressBar(value: 0.72)
