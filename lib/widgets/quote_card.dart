// lib/widgets/quote_card.dart
import 'package:flutter/material.dart';

class QuoteCard extends StatelessWidget {
  const QuoteCard({
    super.key,
    required this.text,
    required this.onTapA,
    required this.onTapB,
  });
  final String text; // \n 포함 가능
  final VoidCallback onTapA;
  final VoidCallback onTapB;

  @override
  Widget build(BuildContext context) {
    final bg = Colors.black.withOpacity(0.04);
    final tt = Theme.of(context).textTheme;

    // 간단한 표시: (A), (B) 토큰을 Chip 으로 교체
    final parts = text.split(RegExp(r'\(A\)|\(B\)'));
    final tokens = RegExp(
      r'\(A\)|\(B\)',
    ).allMatches(text).map((m) => m.group(0)!).toList();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Wrap(
        runSpacing: 8,
        children: [
          RichText(
            text: TextSpan(
              style: tt.titleMedium,
              children: [
                for (int i = 0; i < parts.length; i++) ...[
                  TextSpan(text: parts[i]),
                  if (i < tokens.length)
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ActionChip(
                          label: Text(tokens[i] == '(A)' ? 'A입력' : 'B입력'),
                          onPressed: tokens[i] == '(A)' ? onTapA : onTapB,
                        ),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
