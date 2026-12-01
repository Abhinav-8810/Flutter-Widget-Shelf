import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  final int rating;
  final int max;
  final ValueChanged<int> onChanged;

  const StarRating({
    super.key,
    required this.rating,
    required this.onChanged,
    this.max = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(max, (i) {
        final filled = i < rating;
        return IconButton(
          onPressed: () => onChanged(i + 1),
          iconSize: 32,
          color: const Color(0xFFFFB300),
          icon: Icon(
            filled ? Icons.star_rounded : Icons.star_outline_rounded,
          ),
        );
      }),
    );
  }
}

// Usage:
// StarRating(
//   rating: stars,
//   onChanged: (v) => setState(() => stars = v),
// )
