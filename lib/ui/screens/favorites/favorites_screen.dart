import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/result/result.dart';
import '../../../models/translation_entry.dart';
import '../../widgets/app_scaffold.dart';

/// Favorite translations screen.
final class FavoritesScreen extends ConsumerWidget {
  /// Creates the screen.
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.watch(translationRepositoryProvider);
    return AppScaffold(
      title: 'Favorites',
      child: FutureBuilder<Result<List<TranslationEntry>>>(
        future: repository.history(),
        builder: (context, snapshot) {
          final result = snapshot.data;
          if (result == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (result is Err<List<TranslationEntry>>) {
            return Center(child: Text(result.error.message));
          }
          final entries = (result as Ok<List<TranslationEntry>>).value
              .where((entry) => entry.isFavorite)
              .toList();
          if (entries.isEmpty) {
            return const Center(child: Text('No favorites yet.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              return ListTile(
                leading: const Icon(Icons.star),
                title: Text(entry.translatedText),
                subtitle: Text(entry.sourceText),
              );
            },
          );
        },
      ),
    );
  }
}
