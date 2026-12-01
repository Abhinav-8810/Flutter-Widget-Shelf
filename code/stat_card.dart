import 'package:flutter/material.dart';

/// A dashboard stat card: label, big number, trend chip and a tiny bar sparkline.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.trend,
    this.bars = const [0.4, 0.6, 0.5, 0.8, 0.7, 0.9, 1.0],
  });

  final String label;
  final String value;
  final String trend; // e.g. '+12.4%'
  final List<double> bars; // each value between 0 and 1

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF1976D2);
    const green = Color(0xFF1E9E4E);
    return Container(
      width: 260,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD5DDE5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF6B7A89), fontSize: 13)),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Color(0xFF111827),
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              // Tiny sparkline made of bars
              SizedBox(
                height: 40,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < bars.length; i++)
                      Container(
                        width: 8,
                        height: 40 * bars[i],
                        margin: const EdgeInsets.only(left: 4),
                        decoration: BoxDecoration(
                          color: i == bars.length - 1
                              ? blue
                              : blue.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: green.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.trending_up, size: 14, color: green),
                const SizedBox(width: 4),
                Text(
                  trend,
                  style: const TextStyle(
                    color: green,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Usage:
// StatCard(label: 'Weekly Revenue', value: '₹48,250', trend: '+12.4%')
