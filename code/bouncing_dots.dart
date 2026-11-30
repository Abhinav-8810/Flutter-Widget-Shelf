import 'dart:math';

import 'package:flutter/material.dart';

/// Three dots that bounce one after the other, like a "typing" indicator.
class BouncingDots extends StatefulWidget {
  const BouncingDots({
    super.key,
    this.color = const Color(0xFF1976D2),
    this.size = 16,
    this.height = 18,
  });

  final Color color;
  final double size; // dot diameter
  final double height; // how high a dot jumps

  @override
  State<BouncingDots> createState() => _BouncingDotsState();
}

class _BouncingDotsState extends State<BouncingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.size + widget.height,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(3, (i) {
              // Each dot starts a little later than the one before it.
              final phase = (_controller.value - i * 0.18) % 1.0;
              final dy = -widget.height * max(0.0, sin(phase * 2 * pi));
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: widget.size / 3),
                child: Transform.translate(
                  offset: Offset(0, dy),
                  child: Container(
                    width: widget.size,
                    height: widget.size,
                    decoration: BoxDecoration(
                      color: widget.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}

// Usage:
// BouncingDots(color: Colors.indigo)
