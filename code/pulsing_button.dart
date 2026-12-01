import 'package:flutter/material.dart';

/// A button with a ring that keeps expanding and fading to grab attention.
class PulsingButton extends StatefulWidget {
  const PulsingButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = const Color(0xFF1976D2),
  });

  final String label;
  final VoidCallback onPressed;
  final Color color;

  @override
  State<PulsingButton> createState() => _PulsingButtonState();
}

class _PulsingButtonState extends State<PulsingButton>
    with SingleTickerProviderStateMixin {
  // Repeats forever: 0.0 -> 1.0, then starts again.
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: FilledButton(
        onPressed: widget.onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: widget.color,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        ),
        child: Text(widget.label, style: const TextStyle(fontSize: 16)),
      ),
      builder: (context, button) {
        final t = _controller.value;
        return Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            // The ring grows and fades out as t goes from 0 to 1.
            Positioned.fill(
              child: Transform.scale(
                scale: 1 + 0.5 * t,
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    shape: StadiumBorder(
                      side: BorderSide(
                        color: widget.color.withValues(alpha: 0.6 * (1 - t)),
                        width: 3,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            button!,
          ],
        );
      },
    );
  }
}

// Usage:
// PulsingButton(label: 'Get Started', onPressed: () {})
