import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../widgets/app_scaffold.dart';

/// Offline model management screen.
final class DownloadsScreen extends ConsumerWidget {
  /// Creates the screen.
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final models = ref.watch(modelRepositoryProvider).listModels();
    return AppScaffold(
      title: 'Downloads',
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: models.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final model = models[index];
          return ListTile(
            leading: Icon(
              model.isInstalled
                  ? Icons.check_circle
                  : Icons.download_for_offline,
            ),
            title: Text(model.name),
            subtitle: Text('${model.engine}  ${model.assetPath}'),
            trailing: Text(model.isInstalled ? 'Installed' : 'Pending'),
          );
        },
      ),
    );
  }
}
