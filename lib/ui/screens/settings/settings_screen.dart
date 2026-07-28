import 'package:flutter/material.dart';

import '../../widgets/app_scaffold.dart';

/// Application settings screen.
final class SettingsScreen extends StatelessWidget {
  /// Creates the screen.
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Settings',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Speech', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.speed),
            title: const Text('Speech speed'),
            subtitle: Slider(value: 1, min: 0.5, max: 1.5, onChanged: (_) {}),
          ),
          const ListTile(
            leading: Icon(Icons.record_voice_over),
            title: Text('Voice'),
            subtitle: Text('Default Mandarin'),
          ),
          const Divider(),
          Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'system', label: Text('System')),
              ButtonSegment(value: 'light', label: Text('Light')),
              ButtonSegment(value: 'dark', label: Text('Dark')),
            ],
            selected: const {'system'},
            onSelectionChanged: (_) {},
          ),
          const Divider(height: 32),
          const ListTile(
            leading: Icon(Icons.storage),
            title: Text('Storage usage'),
            subtitle: Text('Model and cache accounting will appear here.'),
          ),
          const ListTile(
            leading: Icon(Icons.cached),
            title: Text('Cache'),
            subtitle: Text('Clear temporary audio and inference files.'),
          ),
        ],
      ),
    );
  }
}
