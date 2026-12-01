import 'package:flutter/material.dart';

/// A heart that pops and turns red when tapped, and grey again when untapped.
class LikeHeartButton extends StatefulWidget {
  const LikeHeartButton({
    super.key,
    this.initiallyLiked = false,
    this.size = 44,
    this.onChanged,
  });

  final bool initiallyLiked;
  final double size;
  final ValueChanged<bool>? onChanged;

  @override
  State<LikeHeartButton> createState() => _LikeHeartButtonState();
}

class _LikeHeartButtonState extends State<LikeHeartButton>
    with SingleTickerProviderStateMixin {
  late bool _liked = widget.initiallyLiked;
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 350),
  );
  // Grow to 1.4x, then settle back to 1x.
  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.4), weight: 40),
    TweenSequenceItem(tween: Tween(begin: 1.4, end: 1.0), weight: 60),
  ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

  void _toggle() {
    setState(() => _liked = !_liked);
    _controller.forward(from: 0);
    widget.onChanged?.call(_liked);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: ScaleTransition(
        scale: _scale,
        child: Icon(
          _liked ? Icons.favorite : Icons.favorite_border,
          color: _liked ? const Color(0xFFD32F2F) : const Color(0xFF6B7A89),
          size: widget.size,
        ),
      ),
    );
  }
}

// Usage:
// LikeHeartButton(onChanged: (liked) {})
