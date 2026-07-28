import 'language.dart';

/// Describes an offline AI model without binding the app to a specific engine.
final class ModelManifest {
  /// Creates a model manifest.
  const ModelManifest({
    required this.id,
    required this.name,
    required this.engine,
    required this.assetPath,
    required this.languages,
    required this.isInstalled,
    required this.sizeBytes,
  });

  /// Stable model id.
  final String id;

  /// Human-readable model name.
  final String name;

  /// Engine name, such as Sherpa-ONNX, NLLB, or Piper.
  final String engine;

  /// Local asset or file path.
  final String assetPath;

  /// Languages covered by the model.
  final List<AppLanguage> languages;

  /// Whether the model is available locally.
  final bool isInstalled;

  /// Approximate storage footprint.
  final int sizeBytes;
}
