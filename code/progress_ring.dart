import 'package:flutter/material.dart';

class ProgressRing extends StatelessWidget {
  final double value; // 0.0 to 1.0
  final double size;
  final Color color;

  const ProgressRing({
    super.key,
    required this.value,
    this.size = 132,
    this.color = const Color(0xFF42A5F5),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: value,
              strokeWidth: 10,
              strokeCap: StrokeCap.round,
              color: color,
              backgroundColor: Colors.grey.shade300,
            ),
          ),
          Text(
            (value * 100).round().toString() + '%',
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// Usage:
// ProgressRing(value: 0.76)
