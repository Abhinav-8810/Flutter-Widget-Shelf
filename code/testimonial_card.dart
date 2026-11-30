import 'package:flutter/material.dart';

/// A customer testimonial card: quote, star rating row and the customer name.
class TestimonialCard extends StatelessWidget {
  const TestimonialCard({
    super.key,
    required this.quote,
    required this.name,
    this.rating = 4,
  });

  final String quote;
  final String name;
  final int rating; // filled stars out of 5

  @override
  Widget build(BuildContext context) {
    const amber = Color(0xFFFFB300);
    return Container(
      width: 320,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD5DDE5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '"$quote"',
            style: const TextStyle(
              color: Color(0xFF1B2733),
              fontSize: 14,
              height: 1.45,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 12),
          // One star icon per point, filled or outlined
          Row(
            children: [
              for (var i = 0; i < 5; i++)
                Icon(
                  i < rating ? Icons.star : Icons.star_border,
                  size: 20,
                  color: amber,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(
              color: Color(0xFF111827),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// Usage:
// TestimonialCard(quote: 'Saved me hours every week. Clean and easy to use.', name: 'Rohan Mehta', rating: 4)
