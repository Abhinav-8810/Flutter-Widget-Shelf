import 'package:flutter/material.dart';

/// Bottom navigation with 4 icon + label tabs and a small top indicator.
class LabeledBottomNavBar extends StatelessWidget {
  const LabeledBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.activeColor = const Color(0xFF1976D2),
    this.inactiveColor = const Color(0xFF6B7A89),
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color activeColor;
  final Color inactiveColor;

  // Each tab is an (icon, label) pair.
  static const List<(IconData, String)> _tabs = [
    (Icons.home_rounded, 'Home'),
    (Icons.search_rounded, 'Search'),
    (Icons.bookmark_rounded, 'Saved'),
    (Icons.person_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          for (int i = 0; i < _tabs.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => onTap(i),
                child: Column(
                  children: [
                    // Small indicator bar on top of the selected tab.
                    Container(
                      height: 3,
                      width: 28,
                      decoration: BoxDecoration(
                        color: i == currentIndex ? activeColor : Colors.transparent,
                        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(3)),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(_tabs[i].$1, size: 24, color: i == currentIndex ? activeColor : inactiveColor),
                          const SizedBox(height: 2),
                          Text(
                            _tabs[i].$2,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: i == currentIndex ? FontWeight.w600 : FontWeight.w400,
                              color: i == currentIndex ? activeColor : inactiveColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Usage:
// LabeledBottomNavBar(currentIndex: 0, onTap: (i) => setState(() => _index = i))
