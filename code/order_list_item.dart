import 'package:flutter/material.dart';

/// An order row: thumbnail placeholder, name, quantity, price in INR, status pill.
class OrderListItem extends StatelessWidget {
  const OrderListItem({
    super.key,
    required this.name,
    required this.quantity,
    required this.price,
    required this.status,
    this.statusColor = const Color(0xFF1E9E4E),
  });

  final String name;
  final int quantity;
  final double price;
  final String status;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          // Gradient box stands in for the product photo
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                colors: [Color(0xFF42A5F5), Color(0xFF7C4DFF)],
              ),
            ),
            child: const Icon(Icons.shopping_bag, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(
                  'Qty: $quantity',
                  style: const TextStyle(color: Color(0xFF6B7A89)),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹${price.toStringAsFixed(0)}',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Usage:
// OrderListItem(name: 'Running Shoes', quantity: 2, price: 2499, status: 'Delivered')
