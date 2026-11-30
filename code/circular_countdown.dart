import 'dart:math' as math;
import 'package:flutter/material.dart';

/// A ring that shrinks as time runs out, with the remaining time inside.
class CircularCountdown extends StatelessWidget {
  const CircularCountdown({
    super.key,
    required this.remaining,
    required this.total,
    this.size = 140,
    this.color = const Color(0xFF1976D2),
  });

  final Duration remaining;
  final Duration total;
  final double size;
  final Color color;

  // Formats a Duration as mm:ss.
  String _format(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final fraction = total.inSeconds == 0
        ? 0.0
        : (remaining.inSeconds / total.inSeconds).clamp(0.0, 1.0).toDouble();
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(fraction, color),
        child: Center(
          child: Text(
            _format(remaining),
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1B2733),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.fraction, this.color);
  final double fraction;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 10.0;
    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: (size.width - stroke) / 2,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, math.pi * 2, false, paint..color = const Color(0xFFECEFF3));
    // The coloured arc starts at the top and sweeps clockwise.
    canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * fraction, false, paint..color = color);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction || old.color != color;
}

// Usage:
// CircularCountdown(remaining: Duration(seconds: 42), total: Duration(seconds: 60))
