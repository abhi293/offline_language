import 'package:flutter/material.dart';

import '../../widgets/animated_waveform.dart';
import '../../widgets/app_scaffold.dart';

/// Continuous conversation mode shell.
final class ConversationScreen extends StatelessWidget {
  /// Creates the screen.
  const ConversationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Conversation',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(
                value: 0,
                icon: Icon(Icons.record_voice_over),
                label: Text('Auto'),
              ),
              ButtonSegment(
                value: 1,
                icon: Icon(Icons.person),
                label: Text('Speaker A'),
              ),
              ButtonSegment(
                value: 2,
                icon: Icon(Icons.person_outline),
                label: Text('Speaker B'),
              ),
            ],
            selected: const {0},
            onSelectionChanged: (_) {},
          ),
          const SizedBox(height: 24),
          const _ConversationBubble(
            speaker: 'Speaker A',
            source: 'Conversation capture is ready for the STT runtime.',
            target: '语音识别模型集成后会显示翻译。',
          ),
          const _ConversationBubble(
            speaker: 'Speaker B',
            source: 'Pause and resume controls are part of the workflow.',
            target: '可以暂停和继续连续对话。',
            alignEnd: true,
          ),
          const SizedBox(height: 24),
          const AnimatedWaveform(active: false),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            children: [
              FilledButton.icon(
                onPressed: null,
                icon: Icon(Icons.play_arrow),
                label: Text('Resume'),
              ),
              FilledButton.tonalIcon(
                onPressed: null,
                icon: Icon(Icons.pause),
                label: Text('Pause'),
              ),
              OutlinedButton.icon(
                onPressed: null,
                icon: Icon(Icons.delete_outline),
                label: Text('Clear'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

final class _ConversationBubble extends StatelessWidget {
  const _ConversationBubble({
    required this.speaker,
    required this.source,
    required this.target,
    this.alignEnd = false,
  });

  final String speaker;
  final String source;
  final String target;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignEnd ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(speaker, style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 8),
                Text(source),
                const SizedBox(height: 8),
                Text(target, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
