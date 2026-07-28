import '../models/language.dart';
import '../models/model_manifest.dart';

/// Reads installed and available model metadata.
abstract interface class ModelRepository {
  /// Lists model packages known to the app.
  List<ModelManifest> listModels();
}

/// Static manifest repository for bundled and future downloadable models.
final class StaticModelRepository implements ModelRepository {
  /// Creates the repository.
  const StaticModelRepository();

  @override
  List<ModelManifest> listModels() => const [
    ModelManifest(
      id: 'sherpa-en-zh-stt',
      name: 'Sherpa-ONNX English/Mandarin STT',
      engine: 'Sherpa-ONNX',
      assetPath: 'assets/models/stt/',
      languages: [AppLanguage.english, AppLanguage.mandarin],
      isInstalled: false,
      sizeBytes: 0,
    ),
    ModelManifest(
      id: 'nllb-en-zh',
      name: 'Quantized NLLB English/Mandarin',
      engine: 'NLLB',
      assetPath: 'assets/models/translation/',
      languages: [AppLanguage.english, AppLanguage.mandarin],
      isInstalled: false,
      sizeBytes: 0,
    ),
    ModelManifest(
      id: 'piper-zh-voice',
      name: 'Piper Mandarin Voice',
      engine: 'Piper',
      assetPath: 'assets/models/tts/',
      languages: [AppLanguage.mandarin],
      isInstalled: false,
      sizeBytes: 0,
    ),
  ];
}
