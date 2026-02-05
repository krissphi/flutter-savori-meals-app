import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/feature/favorite/data/provider/favorite_provider.dart';

Future<void> onFavoriteTap(
  BuildContext context,
  WidgetRef ref,
  String mealId,
) async {
  final favorites = ref.read(favoriteProvider);
  final notifier = ref.read(favoriteProvider.notifier);

  if (favorites.contains(mealId)) {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove favorite?'),
        content: const Text(
          'Are you sure you want to remove this meal from favorites?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      notifier.toggle(mealId);
    }

    return;
  }

  notifier.toggle(mealId);

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Added to favorites ❤️'),
      duration: Duration(seconds: 2),
    ),
  );
}
