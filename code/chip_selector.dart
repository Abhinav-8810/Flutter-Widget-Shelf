import 'package:flutter/material.dart';

class ChipSelector extends StatefulWidget {
  final List<String> items;
  final ValueChanged<String>? onChanged;

  const ChipSelector({super.key, required this.items, this.onChanged});

  @override
  State<ChipSelector> createState() => _ChipSelectorState();
}

class _ChipSelectorState extends State<ChipSelector> {
  String? selected;

  @override
  void initState() {
    super.initState();
    selected = widget.items.isNotEmpty ? widget.items.first : null;
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: widget.items.map((item) {
        return ChoiceChip(
          label: Text(item),
          selected: item == selected,
          selectedColor: const Color(0xFF42A5F5),
          labelStyle: TextStyle(
            color: item == selected ? Colors.white : null,
          ),
          onSelected: (_) {
            setState(() => selected = item);
            widget.onChanged?.call(item);
          },
        );
      }).toList(),
    );
  }
}

// Usage:
// ChipSelector(items: ['All', 'Flutter', 'Dart', 'Firebase'])
