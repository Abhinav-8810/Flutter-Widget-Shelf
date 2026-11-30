import 'package:flutter/material.dart';

/// A segmented toggle where exactly one option is selected at a time.
class SegmentedToggle extends StatelessWidget {
  const SegmentedToggle({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
    this.options = const ['Day', 'Week', 'Month'],
  });

  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final List<String> options;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFECEFF3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          for (int i = 0; i < options.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    // Only the selected segment gets a white "pill".
                    color: i == selectedIndex ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    options[i],
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: i == selectedIndex
                          ? const Color(0xFF111827)
                          : const Color(0xFF6B7A89),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Usage:
// SegmentedToggle(selectedIndex: 1, onChanged: (i) {})
