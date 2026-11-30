import 'package:flutter/material.dart';

/// A slider-style button: drag the thumb to the end to confirm.
class SwipeToConfirmButton extends StatefulWidget {
  const SwipeToConfirmButton({
    super.key,
    required this.onConfirmed,
    this.label = 'Swipe to confirm',
    this.width = 300,
  });

  final VoidCallback onConfirmed;
  final String label;
  final double width;

  @override
  State<SwipeToConfirmButton> createState() => _SwipeToConfirmButtonState();
}

class _SwipeToConfirmButtonState extends State<SwipeToConfirmButton> {
  static const double _thumb = 52;
  double _dx = 0; // how far the thumb has been dragged

  @override
  Widget build(BuildContext context) {
    final maxDx = widget.width - _thumb - 8;
    return Container(
      width: widget.width,
      height: 60,
      decoration: BoxDecoration(
        color: const Color(0xFF1976D2),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Center(
            child: Text(
              widget.label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Positioned(
            left: 4 + _dx,
            child: GestureDetector(
              onHorizontalDragUpdate: (d) => setState(
                () => _dx = (_dx + d.delta.dx).clamp(0.0, maxDx).toDouble(),
              ),
              onHorizontalDragEnd: (_) {
                if (_dx >= maxDx * 0.9) widget.onConfirmed();
                setState(() => _dx = 0); // snap back
              },
              child: Container(
                width: _thumb,
                height: _thumb,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_forward_rounded,
                    color: Color(0xFF1976D2)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Usage:
// SwipeToConfirmButton(onConfirmed: () {})
