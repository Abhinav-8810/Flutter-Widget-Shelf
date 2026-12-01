import 'package:flutter/material.dart';

/// A pricing plan card: plan name, price, feature lines with checks and a button.
class PricingCard extends StatelessWidget {
  const PricingCard({
    super.key,
    required this.plan,
    required this.price,
    this.features = const [
      'Unlimited projects',
      'Priority support',
      'Team collaboration',
    ],
    this.onSelect,
  });

  final String plan;
  final String price; // e.g. '₹499'
  final List<String> features;
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF1976D2);
    return Container(
      width: 280,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: blue, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            plan,
            style: const TextStyle(
              color: blue,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                price,
                style: const TextStyle(
                  color: Color(0xFF111827),
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                ' /month',
                style: TextStyle(color: Color(0xFF6B7A89), fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final feature in features)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, size: 18, color: Color(0xFF1E9E4E)),
                  const SizedBox(width: 8),
                  Text(
                    feature,
                    style: const TextStyle(color: Color(0xFF1B2733), fontSize: 14),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: blue),
              onPressed: onSelect ?? () {},
              child: const Text('Choose plan'),
            ),
          ),
        ],
      ),
    );
  }
}

// Usage:
// PricingCard(plan: 'Pro', price: '₹499', onSelect: () {})
