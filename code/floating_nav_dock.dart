import 'package:flutter/material.dart';

/// Floating rounded dock with 4 icons and a raised centre add button.
class FloatingNavDock extends StatelessWidget {
  const FloatingNavDock({
    super.key,
    this.currentIndex = 0,
    this.onTap,
    this.onAdd,
  });

  final int currentIndex;
  final ValueChanged<int>? onTap;
  final VoidCallback? onAdd;

  // One icon button in the dock.
  Widget _item(int index, IconData icon) {
    final selected = index == currentIndex;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTap?.call(index),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Icon(icon, size: 26, color: selected ? const Color(0xFF1976D2) : const Color(0xFF6B7A89)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 82,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Container(
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 18, offset: const Offset(0, 6))],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _item(0, Icons.home_rounded),
                  _item(1, Icons.explore_outlined),
                  const SizedBox(width: 56), // space under the add button
                  _item(2, Icons.favorite_border_rounded),
                  _item(3, Icons.person_outline_rounded),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            child: GestureDetector(
              onTap: onAdd,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(colors: [Color(0xFF42A5F5), Color(0xFF1976D2)]),
                  boxShadow: [BoxShadow(color: const Color(0xFF1976D2).withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 5))],
                ),
                child: const Icon(Icons.add_rounded, color: Colors.white, size: 30),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Usage:
// FloatingNavDock(currentIndex: 0, onTap: (i) {}, onAdd: () {})
