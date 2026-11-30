import 'package:flutter/material.dart';

/// A contact row: initials avatar, name, phone number and a call button.
class ContactListTile extends StatelessWidget {
  const ContactListTile({
    super.key,
    required this.name,
    required this.phone,
    this.onCall,
    this.avatarColor = const Color(0xFF1976D2),
  });

  final String name;
  final String phone;
  final VoidCallback? onCall;
  final Color avatarColor;

  // Builds "AS" from "Aarav Sharma".
  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    final first = parts.first.isNotEmpty ? parts.first[0] : '';
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        backgroundColor: avatarColor,
        child: Text(
          _initials,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(phone),
      trailing: IconButton(
        icon: const Icon(Icons.call),
        color: const Color(0xFF1E9E4E),
        onPressed: onCall,
      ),
    );
  }
}

// Usage:
// ContactListTile(name: 'Aarav Sharma', phone: '+91 98765 43210', onCall: () {})
