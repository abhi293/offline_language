/// Languages supported by the initial offline translator.
enum AppLanguage {
  /// English language.
  english('en', 'English', 'English'),

  /// Mandarin Chinese.
  mandarin('zh', 'Mandarin', '中文');

  const AppLanguage(this.code, this.label, this.nativeLabel);

  /// Stable language code used by model manifests.
  final String code;

  /// English display label.
  final String label;

  /// Native display label.
  final String nativeLabel;
}

/// Ordered translation direction.
final class LanguagePair {
  /// Creates a language pair.
  const LanguagePair({required this.source, required this.target});

  /// Source language.
  final AppLanguage source;

  /// Target language.
  final AppLanguage target;

  /// Returns the reverse direction.
  LanguagePair swapped() => LanguagePair(source: target, target: source);
}
