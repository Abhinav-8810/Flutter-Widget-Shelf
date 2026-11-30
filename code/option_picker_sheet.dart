import 'package:flutter/material.dart';

/// A bottom sheet where the user picks one option and taps Apply.
class OptionPickerSheet extends StatefulWidget {
  const OptionPickerSheet({
    super.key,
    this.title = 'Sort by',
    this.options = const ['Newest first', 'Price: low to high', 'Top rated'],
    this.initialIndex = 0,
    this.onApply,
  });

  final String title;
  final List<String> options;
  final int initialIndex;
  final ValueChanged<int>? onApply;

  @override
  State<OptionPickerSheet> createState() => _OptionPickerSheetState();
}

class _OptionPickerSheetState extends State<OptionPickerSheet> {
  late int _selected = widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF1976D2);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFD5DDE5),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(widget.title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            ),
            for (var i = 0; i < widget.options.length; i++)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  i == _selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                  color: i == _selected ? blue : const Color(0xFF6B7A89),
                ),
                title: Text(widget.options[i]),
                onTap: () => setState(() => _selected = i),
              ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: blue),
                onPressed: () => widget.onApply?.call(_selected),
                child: const Text('Apply'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens the picker and returns the chosen index (or null if dismissed).
Future<int?> showOptionPickerSheet(BuildContext context) {
  return showModalBottomSheet<int>(
    context: context,
    backgroundColor: Colors.white,
    builder: (ctx) => OptionPickerSheet(onApply: (i) => Navigator.pop(ctx, i)),
  );
}

// Usage:
// final index = await showOptionPickerSheet(context);
// OptionPickerSheet(title: 'Sort by', onApply: (i) {})
