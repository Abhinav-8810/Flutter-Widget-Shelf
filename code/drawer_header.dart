import 'package:flutter/material.dart';

/// Top part of a side drawer: gradient header with avatar, then two menu rows.
class DrawerHeader extends StatelessWidget {
  const DrawerHeader({
    super.key,
    required this.name,
    required this.email,
    this.onProfileTap,
    this.onSettingsTap,
  });

  final String name;
  final String email;
  final VoidCallback? onProfileTap;
  final VoidCallback? onSettingsTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1976D2), Color(0xFF7C4DFF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Text(
                    name.isEmpty ? '?' : name[0].toUpperCase(),
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: Color(0xFF1976D2)),
                  ),
                ),
                const SizedBox(height: 12),
                Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 2),
                Text(email, style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.85))),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline_rounded),
            title: const Text('My Profile'),
            onTap: onProfileTap,
          ),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Settings'),
            onTap: onSettingsTap,
          ),
        ],
      ),
    );
  }
}

// Usage:
// DrawerHeader(name: 'Aarav Sharma', email: 'aarav@example.com')
