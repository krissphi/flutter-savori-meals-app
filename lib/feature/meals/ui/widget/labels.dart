import 'package:flutter/material.dart';

class Labels extends StatelessWidget {
  const Labels({super.key, required this.category, required this.area});

  final String category;
  final String area;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(
      context,
    ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          buildLabels(Colors.orange, category, textStyle),
          const SizedBox(width: 8),
          buildLabels(Colors.grey, area, textStyle),
        ],
      ),
    );
  }
}

Widget buildLabels(Color color, String content, TextStyle? style) {
  final textColor = color == Colors.grey ? Colors.black : color;
  return Container(
    decoration: BoxDecoration(
      color: color.withAlpha(56),
      borderRadius: BorderRadius.circular(16),
    ),

    padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
    child: Text(content, style: style?.copyWith(color: textColor)),
  );
}
