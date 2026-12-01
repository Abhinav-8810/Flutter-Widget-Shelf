import 'package:flutter/material.dart';

/// App bar holding a rounded search field and a filter button.
class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SearchAppBar({
    super.key,
    this.hint = 'Search products',
    this.onChanged,
    this.onFilter,
  });

  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onFilter;

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.15),
      child: SizedBox(
        height: 72,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFECEFF3),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      const Icon(Icons.search_rounded, color: Color(0xFF6B7A89)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          onChanged: onChanged,
                          decoration: InputDecoration(
                            hintText: hint,
                            hintStyle: const TextStyle(color: Color(0xFF6B7A89)),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Filter button.
              Material(
                color: const Color(0xFF1976D2),
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: onFilter,
                  child: const SizedBox(
                    width: 48,
                    height: 48,
                    child: Icon(Icons.tune_rounded, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Usage:
// Scaffold(appBar: SearchAppBar(onChanged: (q) {}, onFilter: () {}))
