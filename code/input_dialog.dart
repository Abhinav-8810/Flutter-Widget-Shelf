import 'package:flutter/material.dart';

/// A dialog with a text field, Cancel and Save buttons.
class InputDialog extends StatefulWidget {
  const InputDialog({
    super.key,
    this.title = 'Rename list',
    this.hint = 'Enter a name',
    this.initialText = '',
    this.onCancel,
    this.onSave,
  });

  final String title;
  final String hint;
  final String initialText;
  final VoidCallback? onCancel;
  final ValueChanged<String>? onSave;

  @override
  State<InputDialog> createState() => _InputDialogState();
}

class _InputDialogState extends State<InputDialog> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initialText);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF1976D2);
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: Text(widget.title, style: const TextStyle(fontSize: 22)),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: InputDecoration(
          hintText: widget.hint,
          filled: true,
          fillColor: const Color(0xFFECEFF3),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: widget.onCancel, child: const Text('Cancel')),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: blue),
          onPressed: () => widget.onSave?.call(_controller.text),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

/// Shows the dialog and returns the typed text (or null if cancelled).
Future<String?> showInputDialog(BuildContext context) {
  return showDialog<String>(
    context: context,
    builder: (ctx) => InputDialog(
      onCancel: () => Navigator.pop(ctx),
      onSave: (text) => Navigator.pop(ctx, text),
    ),
  );
}

// Usage:
// final name = await showInputDialog(context);
// InputDialog(title: 'Rename list', onSave: (text) {})
