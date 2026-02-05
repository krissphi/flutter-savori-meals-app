import 'package:flutter/material.dart';

class Instructions extends StatelessWidget {
  final List<String> instructions;

  const Instructions({super.key, required this.instructions});

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Icon(Icons.restaurant, color: Colors.orangeAccent),
              const SizedBox(width: 8),
              Text(
                "Instructions",
                style: textStyle.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 8.0,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(instructions.length, (index) {
                final instruction = instructions[index];
                return Text('$instruction\n', style: textStyle.bodyLarge);
              }),
            ),
          ),
        ],
      ),
    );
  }
}
