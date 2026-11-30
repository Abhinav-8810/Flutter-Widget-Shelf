import 'dart:math';

import 'package:flutter/material.dart';

/// A card that flips around its Y axis when tapped to reveal the back.
class FlipCard extends StatefulWidget {
  const FlipCard({
    super.key,
    this.frontText = '?',
    this.backText = 'Answer',
    this.width = 150,
    this.height = 190,
  });

  final String frontText;
  final String backText;
  final double width;
  final double height;

  @override
  State<FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 500),
  );
  bool _showBack = false;

  void _flip() {
    _showBack ? _controller.reverse() : _controller.forward();
    _showBack = !_showBack;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _face(String text, Color color, double fontSize) {
    return Container(
      width: widget.width,
      height: widget.height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _flip,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final angle = _controller.value * pi; // 0 to 180 degrees
          final isFront = angle < pi / 2;
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // perspective
              ..rotateY(angle),
            // The back is pre-rotated so its text is not mirrored.
            child: isFront
                ? _face(widget.frontText, const Color(0xFF1976D2), 64)
                : Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(pi),
                    child: _face(widget.backText, const Color(0xFF7C4DFF), 28),
                  ),
          );
        },
      ),
    );
  }
}

// Usage:
// FlipCard(frontText: '?', backText: 'Answer')
