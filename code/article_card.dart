import 'package:flutter/material.dart';

/// A blog article card: gradient banner with tag, headline, author and read time.
class ArticleCard extends StatelessWidget {
  const ArticleCard({
    super.key,
    required this.tag,
    required this.headline,
    required this.author,
    required this.readTime,
    this.onTap,
  });

  final String tag;
  final String headline;
  final String author;
  final String readTime; // e.g. '5 min read'
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD5DDE5)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gradient banner with the tag chip in the corner
            Container(
              height: 110,
              padding: const EdgeInsets.all(12),
              alignment: Alignment.bottomLeft,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF7C4DFF), Color(0xFF42A5F5)],
                ),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    color: Color(0xFF7C4DFF),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    headline,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF111827),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$author  •  $readTime',
                    style: const TextStyle(color: Color(0xFF6B7A89), fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Usage:
// ArticleCard(tag: 'Flutter', headline: 'Getting started with state management', author: 'Meera Nair', readTime: '5 min read')
