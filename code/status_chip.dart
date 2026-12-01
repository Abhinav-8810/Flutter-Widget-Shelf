import 'package:flutter/material.dart';

/// A small pill with a coloured status dot and a label.
class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    required this.color,
  });

  final String label;

  /// Colour of the dot; the pill background is a soft tint of it.
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B2733),
            ),
          ),
        ],
      ),
    );
  }
}

// Usage:
// Row(
//   spacing: 8,
//   children: [
//     StatusChip(label: 'Online', color: Color(0xFF1E9E4E)),
//     StatusChip(label: 'Busy', color: Color(0xFFD32F2F)),
//     StatusChip(label: 'Offline', color: Color(0xFF6B7A89)),
//   ],
// )
