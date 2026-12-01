import 'package:flutter/material.dart';

class PillNavBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  final List<IconData> icons;

  const PillNavBar({
    super.key,
    required this.index,
    required this.onTap,
    required this.icons,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(icons.length, (i) {
          final selected = i == index;
          return GestureDetector(
            onTap: () => onTap(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFF42A5F5)
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(icons[i], color: Colors.white),
            ),
          );
        }),
      ),
    );
  }
}

// Usage (Scaffold):
// bottomNavigationBar: PillNavBar(
//   index: current,
//   onTap: (i) => setState(() => current = i),
//   icons: const [Icons.home, Icons.search, Icons.favorite, Icons.person],
// )
