import 'package:flutter/material.dart';

/// Displays recognized text, translated text, and pinyin.
final class TranslationCard extends StatelessWidget {
  /// Creates a card.
  const TranslationCard({
    required this.sourceText,
    required this.translatedText,
    this.pinyin,
    this.errorMessage,
    super.key,
  });

  /// Recognized source text.
  final String sourceText;

  /// Translated target text.
  final String translatedText;

  /// Optional pinyin display.
  final String? pinyin;

  /// Optional recoverable error.
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Recognized speech', style: textTheme.labelLarge),
            const SizedBox(height: 8),
            Text(
              sourceText.isEmpty
                  ? 'Tap the microphone or type text.'
                  : sourceText,
            ),
            const Divider(height: 32),
            Text('Translation', style: textTheme.labelLarge),
            const SizedBox(height: 8),
            Text(
              translatedText.isEmpty
                  ? 'Offline translation output'
                  : translatedText,
              style: textTheme.headlineSmall,
            ),
            if (pinyin != null && pinyin!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(pinyin!, style: textTheme.titleMedium),
            ],
            if (errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
