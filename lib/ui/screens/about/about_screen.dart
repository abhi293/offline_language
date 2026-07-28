import 'package:flutter/material.dart';

import '../../widgets/app_scaffold.dart';

/// About screen.
final class AboutScreen extends StatelessWidget {
  /// Creates the screen.
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'About',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Icon(
            Icons.translate,
            size: 64,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text(
            'Offline Translator',
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Built for local English and Mandarin voice translation with '
            'swappable speech, translation, pinyin, and voice engines.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
