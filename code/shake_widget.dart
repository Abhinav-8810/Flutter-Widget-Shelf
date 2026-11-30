import 'dart:math';

import 'package:flutter/material.dart';

/// Shakes its [child] left and right whenever [shakeCount] increases.
class ShakeWidget extends StatefulWidget {
  const ShakeWidget({
    super.key,
    required this.child,
    this.shakeCount = 0,
    this.amplitude = 10,
    this.duration = const Duration(milliseconds: 500),
  });

  final Widget child;
  final int shakeCount; // bump this number to trigger a shake
  final double amplitude; // max distance in pixels
  final Duration duration;

  @override
  State<ShakeWidget> createState() => _ShakeWidgetState();
}

class _ShakeWidgetState extends State<ShakeWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: widget.duration);

  @override
  void didUpdateWidget(ShakeWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.shakeCount != oldWidget.shakeCount) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final t = _controller.value;
        // 4 full swings that fade out as t approaches 1.
        final dx = sin(t * 2 * pi * 4) * widget.amplitude * (1 - t);
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
    );
  }
}

// Usage:
// ShakeWidget(
//   shakeCount: errorCount,
//   child: TextField(decoration: InputDecoration(errorText: 'Wrong PIN')),
// )
