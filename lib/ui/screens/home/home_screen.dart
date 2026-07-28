import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../widgets/animated_waveform.dart';
import '../../widgets/app_scaffold.dart';
import '../../widgets/language_selector.dart';
import '../../widgets/microphone_button.dart';
import '../../widgets/translation_card.dart';
import 'home_controller.dart';

/// Primary translation screen.
final class HomeScreen extends ConsumerWidget {
  /// Creates the screen.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeControllerProvider);
    final controller = ref.read(homeControllerProvider.notifier);
    return AppScaffold(
      title: 'Offline Translator',
      actions: [
        IconButton(
          tooltip: 'History',
          onPressed: () => context.go(AppRoutes.history),
          icon: const Icon(Icons.history),
        ),
      ],
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LanguageSelector(
            pair: state.pair,
            onSourceChanged: controller.setSourceLanguage,
            onTargetChanged: controller.setTargetLanguage,
            onSwap: controller.swapLanguages,
          ),
          const SizedBox(height: 20),
          TextField(
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Recognized or typed speech',
            ),
            onChanged: controller.setSourceText,
          ),
          const SizedBox(height: 20),
          Center(
            child: MicrophoneButton(
              isRecording: state.isRecording,
              onPressed: controller.toggleRecording,
            ),
          ),
          const SizedBox(height: 12),
          AnimatedWaveform(active: state.isRecording),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: state.isBusy ? null : controller.translate,
            icon: state.isBusy
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.translate),
            label: const Text('Translate Offline'),
          ),
          const SizedBox(height: 20),
          TranslationCard(
            sourceText: state.sourceText,
            translatedText: state.translatedText,
            pinyin: state.pinyin,
            errorMessage: state.errorMessage,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              IconButton.filledTonal(
                tooltip: 'Play translation',
                onPressed: () {},
                icon: const Icon(Icons.play_arrow),
              ),
              IconButton.filledTonal(
                tooltip: 'Copy translation',
                onPressed: () {},
                icon: const Icon(Icons.copy),
              ),
              IconButton.filledTonal(
                tooltip: 'Share translation',
                onPressed: () {},
                icon: const Icon(Icons.share),
              ),
              IconButton.filledTonal(
                tooltip: 'Favorite translation',
                onPressed: () {},
                icon: const Icon(Icons.star_border),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
