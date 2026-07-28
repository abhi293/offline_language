import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/result/result.dart';
import '../../../models/translation_entry.dart';
import '../../widgets/app_scaffold.dart';

/// Translation history screen.
final class HistoryScreen extends ConsumerWidget {
  /// Creates the screen.
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.watch(translationRepositoryProvider);
    return AppScaffold(
      title: 'History',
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
          final entries = (result as Ok<List<TranslationEntry>>).value;
          if (entries.isEmpty) {
            return const Center(child: Text('No translations yet.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: entries.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final entry = entries[index];
              return ListTile(
                title: Text(entry.translatedText),
                subtitle: Text(entry.sourceText),
                trailing: Icon(
                  entry.isFavorite ? Icons.star : Icons.chevron_right,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
