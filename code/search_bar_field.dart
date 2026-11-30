import 'package:flutter/material.dart';

/// A rounded search field with a search icon and a clear button.
class SearchBarField extends StatefulWidget {
  const SearchBarField({
    super.key,
    this.hint = 'Search',
    this.initialText = '',
    this.onChanged,
    this.onSubmitted,
  });

  final String hint;
  final String initialText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<SearchBarField> createState() => _SearchBarFieldState();
}

class _SearchBarFieldState extends State<SearchBarField> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initialText);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Rebuild only when the text changes, to show or hide the clear button.
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _controller,
      builder: (context, value, _) {
        return TextField(
          controller: _controller,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
          textInputAction: TextInputAction.search,
          style: const TextStyle(fontSize: 16, color: Color(0xFF111827)),
          decoration: InputDecoration(
            hintText: widget.hint,
            filled: true,
            fillColor: const Color(0xFFECEFF3),
            prefixIcon: const Icon(Icons.search, color: Color(0xFF6B7A89)),
            suffixIcon: value.text.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.cancel, color: Color(0xFF6B7A89)),
                    onPressed: () {
                      _controller.clear();
                      widget.onChanged?.call('');
                    },
                  ),
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: BorderSide.none,
            ),
          ),
        );
      },
    );
  }
}

// Usage:
// SearchBarField(hint: 'Search widgets', onChanged: (text) {})
