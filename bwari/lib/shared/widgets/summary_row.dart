import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:flutter/material.dart';

class SummaryRow extends StatelessWidget {
  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: bold
                ? context.bodyMedium.copyWith(fontWeight: FontWeight.w700)
                : context.bodySmall,
          ),
          Text(value, style: bold ? context.h4 : context.bodyMedium),
        ],
      ),
    );
  }
}