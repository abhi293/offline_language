import 'package:flutter/material.dart';

import '../../models/language.dart';

/// Language pair selector with a swap action.
final class LanguageSelector extends StatelessWidget {
  /// Creates a selector.
  const LanguageSelector({
    required this.pair,
    required this.onSourceChanged,
    required this.onTargetChanged,
    required this.onSwap,
    super.key,
  });

  /// Current language pair.
  final LanguagePair pair;

  /// Source language callback.
  final ValueChanged<AppLanguage> onSourceChanged;

  /// Target language callback.
  final ValueChanged<AppLanguage> onTargetChanged;

  /// Swap callback.
  final VoidCallback onSwap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _LanguageMenu(value: pair.source, onChanged: onSourceChanged),
        ),
        IconButton.filledTonal(
          tooltip: 'Swap languages',
          onPressed: onSwap,
          icon: const Icon(Icons.swap_horiz),
        ),
        Expanded(
          child: _LanguageMenu(value: pair.target, onChanged: onTargetChanged),
        ),
      ],
    );
  }
}

final class _LanguageMenu extends StatelessWidget {
  const _LanguageMenu({required this.value, required this.onChanged});

  final AppLanguage value;
  final ValueChanged<AppLanguage> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<AppLanguage>(
      initialValue: value,
      items: AppLanguage.values
          .map(
            (language) => DropdownMenuItem(
              value: language,
              child: Text('${language.label}  ${language.nativeLabel}'),
            ),
          )
          .toList(),
      onChanged: (language) {
        if (language != null) {
          onChanged(language);
        }
      },
    );
  }
}
