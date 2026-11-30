import 'package:flutter/material.dart';

/// A 0-100 slider with a gradient track and a value bubble above the thumb.
class CustomSlider extends StatefulWidget {
  const CustomSlider({super.key, this.initialValue = 60, this.onChanged});

  final double initialValue;
  final ValueChanged<double>? onChanged;

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  static const double _thumb = 24;
  late double _value = widget.initialValue;

  void _update(double dx, double travel) {
    setState(() => _value = (dx / travel * 100).clamp(0.0, 100.0));
    widget.onChanged?.call(_value);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final travel = constraints.maxWidth - _thumb; // thumb movement range
      final x = travel * _value / 100;
      return GestureDetector(
        onTapDown: (d) => _update(d.localPosition.dx - _thumb / 2, travel),
        onHorizontalDragUpdate: (d) =>
            _update(d.localPosition.dx - _thumb / 2, travel),
        child: SizedBox(
          height: 56,
          child: Stack(clipBehavior: Clip.none, children: [
            // Grey track with a gradient active part on top
            Positioned(
              left: _thumb / 2, right: _thumb / 2, top: 36,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: ColoredBox(
                  color: const Color(0xFFECEFF3),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: _value / 100,
                      child: const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF42A5F5), Color(0xFF7C4DFF)],
                          ),
                        ),
                        child: SizedBox(height: 8),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Round thumb
            Positioned(
              left: x, top: 28, width: _thumb, height: _thumb,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF7C4DFF), width: 3),
                ),
              ),
            ),
            // Value bubble above the thumb
            Positioned(
              left: x - 8, top: 0, width: 40, height: 24,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    _value.round().toString(),
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ),
              ),
            ),
          ]),
        ),
      );
    });
  }
}

// Usage:
// CustomSlider(initialValue: 60, onChanged: (value) {})
