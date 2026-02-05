import 'package:flutter/material.dart';

class ActionsDetail extends StatelessWidget {
  const ActionsDetail({
    super.key,
    required this.toYoutube,
    required this.toSource,
  });

  final VoidCallback toYoutube;
  final VoidCallback toSource;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Flexible(
            flex: 1,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrangeAccent,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: toYoutube,
              icon: Icon(Icons.play_circle_fill, color: Colors.white),
              label: Text(
                'Watch Video',
                style: textStyle.bodyMedium?.copyWith(color: Colors.white),
              ),
            ),
          ),

          const SizedBox(width: 8),
          Flexible(
            flex: 1,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: toSource,
              icon: Icon(Icons.link, color: Colors.black),
              label: Text(
                'Source',
                style: textStyle.bodyMedium?.copyWith(color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
