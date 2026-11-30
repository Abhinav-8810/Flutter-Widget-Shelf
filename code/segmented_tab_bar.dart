import 'package:flutter/material.dart';

/// Rounded track of tabs with a white pill that slides to the selected tab.
class SegmentedTabBar extends StatefulWidget {
  const SegmentedTabBar({
    super.key,
    this.labels = const ['Daily', 'Weekly', 'Monthly'],
    this.onChanged,
  });

  final List<String> labels;
  final ValueChanged<int>? onChanged;

  @override
  State<SegmentedTabBar> createState() => _SegmentedTabBarState();
}

class _SegmentedTabBarState extends State<SegmentedTabBar> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final count = widget.labels.length;
    // Convert the selected index to an alignment from -1 (left) to 1 (right).
    final x = count < 2 ? 0.0 : -1 + 2 * _selected / (count - 1);
    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFECEFF3),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedAlign(
              alignment: Alignment(x, 0),
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              child: FractionallySizedBox(
                widthFactor: 1 / count,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 6, offset: const Offset(0, 2))],
                  ),
                ),
              ),
            ),
          ),
          Row(
            children: [
              for (int i = 0; i < count; i++)
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      setState(() => _selected = i);
                      widget.onChanged?.call(i);
                    },
                    child: Center(
                      child: Text(
                        widget.labels[i],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: i == _selected ? const Color(0xFF1976D2) : const Color(0xFF6B7A89),
                        ),
                      ),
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
// SegmentedTabBar(labels: ['Daily', 'Weekly', 'Monthly'], onChanged: (i) {})
