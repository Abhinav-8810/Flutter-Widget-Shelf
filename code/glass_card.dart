import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double blur;

  const GlassCard({super.key, required this.child, this.blur = 12});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.38),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

// Usage (needs something colourful behind it):
// Stack(children: [
//   Container(decoration: BoxDecoration(gradient: ...)),
//   GlassCard(child: Text('Hello')),
// ])
