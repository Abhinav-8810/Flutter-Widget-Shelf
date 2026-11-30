import 'package:flutter/material.dart';

/// Counts up from 0 to [value]. Tap the number to replay the animation.
class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    this.duration = const Duration(milliseconds: 1200),
    this.style = const TextStyle(
      fontSize: 48,
      fontWeight: FontWeight.w800,
      color: Color(0xFF1B2733),
    ),
  });

  final int value;
  final Duration duration;
  final TextStyle style;

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter> {
  int _plays = 0; // changing the key restarts the animation

  // 1280 -> "1,280"
  String _format(int n) => n.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (match) => ',',
      );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _plays++),
      child: TweenAnimationBuilder<int>(
        key: ValueKey(_plays),
        tween: IntTween(begin: 0, end: widget.value),
        duration: widget.duration,
        curve: Curves.easeOutCubic,
        builder: (context, current, _) {
          return Text(_format(current), style: widget.style);
        },
      ),
    );
  }
}

// Usage:
// AnimatedCounter(value: 1280)
