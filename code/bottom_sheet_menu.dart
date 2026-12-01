import 'package:flutter/material.dart';

/// A bottom sheet with a drag handle and a few action rows.
class BottomSheetMenu extends StatelessWidget {
  const BottomSheetMenu({
    super.key,
    this.onShare,
    this.onEdit,
    this.onDelete,
  });

  final VoidCallback? onShare;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 36,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFD5DDE5),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.share_outlined),
            title: const Text('Share'),
            onTap: onShare,
          ),
          ListTile(
            leading: const Icon(Icons.edit_outlined),
            title: const Text('Edit'),
            onTap: onEdit,
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline, color: Color(0xFFD32F2F)),
            title: const Text('Delete', style: TextStyle(color: Color(0xFFD32F2F))),
            onTap: onDelete,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

/// Opens the menu as a modal bottom sheet.
Future<void> showBottomSheetMenu(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.white,
    showDragHandle: false,
    builder: (ctx) => BottomSheetMenu(onShare: () => Navigator.pop(ctx)),
  );
}

// Usage:
// await showBottomSheetMenu(context);
// BottomSheetMenu(onShare: () {}, onEdit: () {}, onDelete: () {})
