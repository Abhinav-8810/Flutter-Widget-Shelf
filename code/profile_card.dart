import 'package:flutter/material.dart';

/// A compact profile card: initials avatar, name, role and a Follow button.
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.name,
    required this.role,
    required this.initials,
    this.onFollow,
  });

  final String name;
  final String role;
  final String initials;
  final VoidCallback? onFollow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD5DDE5)),
      ),
      child: Row(
        children: [
          // Avatar circle showing the initials
          CircleAvatar(
            radius: 28,
            backgroundColor: const Color(0xFF1976D2),
            child: Text(
              initials,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF1B2733),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  role,
                  style: const TextStyle(color: Color(0xFF6B7A89), fontSize: 13),
                ),
              ],
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF1976D2),
            ),
            onPressed: onFollow ?? () {},
            child: const Text('Follow'),
          ),
        ],
      ),
    );
  }
}

// Usage:
// ProfileCard(name: 'Aarav Sharma', role: 'Flutter Developer', initials: 'AS', onFollow: () {})
